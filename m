From: "hoh" <hoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: llama_index: Workflows fail unless due to trying to write to the Nix Store
Date: Thu, 03 Jul 2025 15:29:06 +0000
Message-ID: <422123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422123
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Running a llama_index workflow fails due the process attempting to write to the Nix store.

> llama_index.core.workflow.errors.WorkflowRuntimeError: Error in step 'init_run': [Errno 30] Read-only file system: '/nix/store/xdfy4ri8kzl97kajdrhccjy6rf86iznm-python3-3.12.11-env/lib/python3.12/site-packages/llama_index/core/_static/tiktoken_cache/9b5ad71b2ce5302211f9c61530b329a4922fc6a4.ca6735bc-0bee-418f-993d-a400950b88b4.tmp'

This can be avoided by setting the following two environment variables to point to writable directories:
`TIKTOKEN_CACHE_DIR`
`DATA_GYM_CACHE_DIR`

### Steps to reproduce

Run the following script with Python:
```
from llama_index.core.agent.workflow import AgentWorkflow, ReActAgent
from llama_index.llms.openai_like import OpenAILike

llm = OpenAILike(
    model_name="Mistral/Mistral-Small-3.2-24B-Instruct-2506",
    api_base="http://localhost:8080/v1",
    api_key="fake",
)

addition_agent = ReActAgent(
    name="add_agent",
    description="Is able to add two integers",
    system_prompt="A helpful assistant that can use a tool to add numbers.",
    llm=llm,
)

# Create the workflow
workflow = AgentWorkflow(
    agents=[addition_agent],
    root_agent="multiply_agent",
)

# Run the system
async def main():
    response = await workflow.run(user_msg="Can you add 5 and 3?")
    print(">", response)

if __name__ == "__main__":
    import asyncio
    asyncio.run(main())
```
### Expected behaviour

The workflow runs and does not raise an error

### Screenshots

_No response_

### Relevant log output
```console
Exception in callback Dispatcher.span.<locals>.wrapper.<locals>.handle_future_result(span_id='Workflow.run...-20284fc9df81', bound_args=<BoundArgumen...StartEvent())>, instance=<llama_index....x7fbe4017a1e0>, context=<_contextvars...x7fba27b71940>)(<WorkflowHand...c30d6f.tmp'")>) at /nix/store/xdfy4ri8kzl97kajdrhccjy6rf86iznm-python3-3.12.11-env/lib/python3.12/site-packages/llama_index/core/instrumentation/dispatcher.py:276
handle: <Handle Dispatcher.span.<locals>.wrapper.<locals>.handle_future_result(span_id='Workflow.run...-20284fc9df81', bound_args=<BoundArgumen...StartEvent())>, instance=<llama_index....x7fbe4017a1e0>, context=<_contextvars...x7fba27b71940>)(<WorkflowHand...c30d6f.tmp'")>) at /nix/store/xdfy4ri8kzl97kajdrhccjy6rf86iznm-python3-3.12.11-env/lib/python3.12/site-packages/llama_index/core/instrumentation/dispatcher.py:276>
Traceback (most recent call last):
  File "/nix/store/xdfy4ri8kzl97kajdrhccjy6rf86iznm-python3-3.12.11-env/lib/python3.12/site-packages/llama_index/core/workflow/context.py", line 618, in _step_worker
    new_ev = await instrumented_step(**kwargs)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/xdfy4ri8kzl97kajdrhccjy6rf86iznm-python3-3.12.11-env/lib/python3.12/site-packages/llama_index/core/instrumentation/dispatcher.py", line 370, in async_wrapper
    result = await func(*args, **kwargs)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/xdfy4ri8kzl97kajdrhccjy6rf86iznm-python3-3.12.11-env/lib/python3.12/site-packages/llama_index/core/agent/workflow/multi_agent_workflow.py", line 311, in init_run
    await self._init_context(ctx, ev)
  File "/nix/store/xdfy4ri8kzl97kajdrhccjy6rf86iznm-python3-3.12.11-env/lib/python3.12/site-packages/llama_index/core/agent/workflow/multi_agent_workflow.py", line 257, in _init_context
    default_memory = default_memory or ChatMemoryBuffer.from_defaults(
                                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/xdfy4ri8kzl97kajdrhccjy6rf86iznm-python3-3.12.11-env/lib/python3.12/site-packages/llama_index/core/memory/chat_memory_buffer.py", line 78, in from_defaults
    tokenizer_fn=tokenizer_fn or get_tokenizer(),
                                 ^^^^^^^^^^^^^^^
  File "/nix/store/xdfy4ri8kzl97kajdrhccjy6rf86iznm-python3-3.12.11-env/lib/python3.12/site-packages/llama_index/core/utils.py", line 162, in get_tokenizer
    enc = tiktoken.encoding_for_model(model_name)
          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/xdfy4ri8kzl97kajdrhccjy6rf86iznm-python3-3.12.11-env/lib/python3.12/site-packages/tiktoken/model.py", line 110, in encoding_for_model
    return get_encoding(encoding_name_for_model(model_name))
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/xdfy4ri8kzl97kajdrhccjy6rf86iznm-python3-3.12.11-env/lib/python3.12/site-packages/tiktoken/registry.py", line 86, in get_encoding
    enc = Encoding(**constructor())
                     ^^^^^^^^^^^^^
  File "/nix/store/xdfy4ri8kzl97kajdrhccjy6rf86iznm-python3-3.12.11-env/lib/python3.12/site-packages/tiktoken_ext/openai_public.py", line 76, in cl100k_base
    mergeable_ranks = load_tiktoken_bpe(
                      ^^^^^^^^^^^^^^^^^^
  File "/nix/store/xdfy4ri8kzl97kajdrhccjy6rf86iznm-python3-3.12.11-env/lib/python3.12/site-packages/tiktoken/load.py", line 148, in load_tiktoken_bpe
    contents = read_file_cached(tiktoken_bpe_file, expected_hash)
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/xdfy4ri8kzl97kajdrhccjy6rf86iznm-python3-3.12.11-env/lib/python3.12/site-packages/tiktoken/load.py", line 75, in read_file_cached
    with open(tmp_filename, "wb") as f:
         ^^^^^^^^^^^^^^^^^^^^^^^^
OSError: [Errno 30] Read-only file system: '/nix/store/xdfy4ri8kzl97kajdrhccjy6rf86iznm-python3-3.12.11-env/lib/python3.12/site-packages/llama_index/core/_static/tiktoken_cache/9b5ad71b2ce5302211f9c61530b329a4922fc6a4.05f51bc7-41b6-49c7-a922-b187f0c30d6f.tmp'

The above exception was the direct cause of the following exception:

Traceback (most recent call last):
  File "/nix/store/89laaz8x9pdydxzz74p0vd8vdj0szqbq-python3-3.12.11/lib/python3.12/asyncio/events.py", line 88, in _run
    self._context.run(self._callback, *self._args)
  File "/nix/store/xdfy4ri8kzl97kajdrhccjy6rf86iznm-python3-3.12.11-env/lib/python3.12/site-packages/llama_index/core/instrumentation/dispatcher.py", line 288, in handle_future_result
    raise exception
  File "/nix/store/xdfy4ri8kzl97kajdrhccjy6rf86iznm-python3-3.12.11-env/lib/python3.12/site-packages/llama_index/core/workflow/workflow.py", line 403, in _run_workflow
    raise exception_raised
  File "/nix/store/xdfy4ri8kzl97kajdrhccjy6rf86iznm-python3-3.12.11-env/lib/python3.12/site-packages/llama_index/core/workflow/context.py", line 627, in _step_worker
    raise WorkflowRuntimeError(
llama_index.core.workflow.errors.WorkflowRuntimeError: Error in step 'init_run': [Errno 30] Read-only file system: '/nix/store/xdfy4ri8kzl97kajdrhccjy6rf86iznm-python3-3.12.11-env/lib/python3.12/site-packages/llama_index/core/_static/tiktoken_cache/9b5ad71b2ce5302211f9c61530b329a4922fc6a4.05f51bc7-41b6-49c7-a922-b187f0c30d6f.tmp'
Traceback (most recent call last):
  File "/nix/store/xdfy4ri8kzl97kajdrhccjy6rf86iznm-python3-3.12.11-env/lib/python3.12/site-packages/llama_index/core/workflow/context.py", line 618, in _step_worker
    new_ev = await instrumented_step(**kwargs)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/xdfy4ri8kzl97kajdrhccjy6rf86iznm-python3-3.12.11-env/lib/python3.12/site-packages/llama_index/core/instrumentation/dispatcher.py", line 370, in async_wrapper
    result = await func(*args, **kwargs)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/xdfy4ri8kzl97kajdrhccjy6rf86iznm-python3-3.12.11-env/lib/python3.12/site-packages/llama_index/core/agent/workflow/multi_agent_workflow.py", line 311, in init_run
    await self._init_context(ctx, ev)
  File "/nix/store/xdfy4ri8kzl97kajdrhccjy6rf86iznm-python3-3.12.11-env/lib/python3.12/site-packages/llama_index/core/agent/workflow/multi_agent_workflow.py", line 257, in _init_context
    default_memory = default_memory or ChatMemoryBuffer.from_defaults(
                                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/xdfy4ri8kzl97kajdrhccjy6rf86iznm-python3-3.12.11-env/lib/python3.12/site-packages/llama_index/core/memory/chat_memory_buffer.py", line 78, in from_defaults
    tokenizer_fn=tokenizer_fn or get_tokenizer(),
                                 ^^^^^^^^^^^^^^^
  File "/nix/store/xdfy4ri8kzl97kajdrhccjy6rf86iznm-python3-3.12.11-env/lib/python3.12/site-packages/llama_index/core/utils.py", line 162, in get_tokenizer
    enc = tiktoken.encoding_for_model(model_name)
          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/xdfy4ri8kzl97kajdrhccjy6rf86iznm-python3-3.12.11-env/lib/python3.12/site-packages/tiktoken/model.py", line 110, in encoding_for_model
    return get_encoding(encoding_name_for_model(model_name))
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/xdfy4ri8kzl97kajdrhccjy6rf86iznm-python3-3.12.11-env/lib/python3.12/site-packages/tiktoken/registry.py", line 86, in get_encoding
    enc = Encoding(**constructor())
                     ^^^^^^^^^^^^^
  File "/nix/store/xdfy4ri8kzl97kajdrhccjy6rf86iznm-python3-3.12.11-env/lib/python3.12/site-packages/tiktoken_ext/openai_public.py", line 76, in cl100k_base
    mergeable_ranks = load_tiktoken_bpe(
                      ^^^^^^^^^^^^^^^^^^
  File "/nix/store/xdfy4ri8kzl97kajdrhccjy6rf86iznm-python3-3.12.11-env/lib/python3.12/site-packages/tiktoken/load.py", line 148, in load_tiktoken_bpe
    contents = read_file_cached(tiktoken_bpe_file, expected_hash)
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/xdfy4ri8kzl97kajdrhccjy6rf86iznm-python3-3.12.11-env/lib/python3.12/site-packages/tiktoken/load.py", line 75, in read_file_cached
    with open(tmp_filename, "wb") as f:
         ^^^^^^^^^^^^^^^^^^^^^^^^
OSError: [Errno 30] Read-only file system: '/nix/store/xdfy4ri8kzl97kajdrhccjy6rf86iznm-python3-3.12.11-env/lib/python3.12/site-packages/llama_index/core/_static/tiktoken_cache/9b5ad71b2ce5302211f9c61530b329a4922fc6a4.05f51bc7-41b6-49c7-a922-b187f0c30d6f.tmp'

The above exception was the direct cause of the following exception:

Traceback (most recent call last):
  File "/home/sepal/Playground/HuggingFace-Agents-Course/unit-2.2/workflows/w02-minimized.py", line 30, in <module>
    asyncio.run(main())
  File "/nix/store/89laaz8x9pdydxzz74p0vd8vdj0szqbq-python3-3.12.11/lib/python3.12/asyncio/runners.py", line 195, in run
    return runner.run(main)
           ^^^^^^^^^^^^^^^^
  File "/nix/store/89laaz8x9pdydxzz74p0vd8vdj0szqbq-python3-3.12.11/lib/python3.12/asyncio/runners.py", line 118, in run
    return self._loop.run_until_complete(task)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/89laaz8x9pdydxzz74p0vd8vdj0szqbq-python3-3.12.11/lib/python3.12/asyncio/base_events.py", line 691, in run_until_complete
    return future.result()
           ^^^^^^^^^^^^^^^
  File "/home/sepal/Playground/HuggingFace-Agents-Course/unit-2.2/workflows/w02-minimized.py", line 25, in main
    response = await workflow.run(user_msg="Can you add 5 and 3?")
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/xdfy4ri8kzl97kajdrhccjy6rf86iznm-python3-3.12.11-env/lib/python3.12/site-packages/llama_index/core/workflow/workflow.py", line 403, in _run_workflow
    raise exception_raised
  File "/nix/store/xdfy4ri8kzl97kajdrhccjy6rf86iznm-python3-3.12.11-env/lib/python3.12/site-packages/llama_index/core/workflow/context.py", line 627, in _step_worker
    raise WorkflowRuntimeError(
llama_index.core.workflow.errors.WorkflowRuntimeError: Error in step 'init_run': [Errno 30] Read-only file system: '/nix/store/xdfy4ri8kzl97kajdrhccjy6rf86iznm-python3-3.12.11-env/lib/python3.12/site-packages/llama_index/core/_static/tiktoken_cache/9b5ad71b2ce5302211f9c61530b329a4922fc6a4.05f51bc7-41b6-49c7-a922-b187f0c30d6f.tmp'
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.3, NixOS, 25.05 (Warbler), 25.05.20250625.7284e2d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"home-manager-25.05.tar.gz, nixos-25.05, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/store/rf07lvgmjakj2mnwbd99n2bdd76sjvps-source`

### Notify maintainers

@fabaff

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/422123
