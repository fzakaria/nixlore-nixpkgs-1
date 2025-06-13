From: "gotlougit" <gotlougit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: aider-chat: No module named 'openai.types.chat.chat_completion_audio_param'
Date: Fri, 13 Jun 2025 06:51:31 +0000
Message-ID: <416354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416354
X-GitHub-Login: gotlougit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When I try to use aider with OpenRouter models, I get an error related to a missing dependency and I am unable to use aider properly.

### Steps to reproduce

1. Install `aider-chat-full` or `aider-chat`
2. Attempt to run aider with OpenAI endpoint/OpenRouter hosted model
3. Enter a prompt

### Expected behaviour

The prompt is properly processed and a response is streamed in.

### Screenshots

_No response_

### Relevant log output
```console
Unable to count tokens: No module named 'openai.types.chat.chat_completion_audio_param'
Unable to count tokens: No module named 'openai.types.chat.chat_completion_audio_param'
Unable to count tokens: No module named 'openai.types.chat.chat_completion_audio_param'
Unable to count tokens: No module named 'openai.types.chat.chat_completion_audio_param'
Unable to count tokens: No module named 'openai.types.chat.chat_completion_audio_param'
Unable to count tokens: No module named 'openai.types.chat.chat_completion_audio_param'
Unable to count tokens: No module named 'openai.types.chat.chat_completion_audio_param'
Unable to count tokens: No module named 'openai.types.chat.chat_completion_audio_param'
Unable to count tokens: No module named 'openai.types.chat.chat_completion_audio_param'
Unable to count tokens: No module named 'openai.types.chat.chat_completion_audio_param'
Unable to count tokens: No module named 'openai.types.chat.chat_completion_audio_param'
Unable to count tokens: No module named 'openai.types.chat.chat_completion_audio_param'
Unable to count tokens: No module named 'openai.types.chat.chat_completion_audio_param'

# Uncaught ModuleNotFoundError in openai.py line 26

Aider version: 0.84.0
Python version: 3.12.10
Platform: Linux-6.12.32-x86_64-with-glibc2.40
Python implementation: CPython
Virtual environment: No
OS: Linux 6.12.32 (64bit)
Git version: git version 2.49.0

An uncaught exception occurred:


Traceback (most recent call last):
  File ".aider-wrapped", line 9, in <module>
    sys.exit(main())
             ^^^^^^
  File "main.py", line 1154, in main
    coder.run()
  File "base_coder.py", line 882, in run
    self.run_one(user_message, preproc)
  File "base_coder.py", line 923, in run_one
    message = self.preproc_user_input(user_message)
              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "base_coder.py", line 912, in preproc_user_input
    return self.commands.run(inp)
           ^^^^^^^^^^^^^^^^^^^^^^
  File "commands.py", line 319, in run
    return self.do_run(command, rest_inp)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "commands.py", line 291, in do_run
    return cmd_method(args)
           ^^^^^^^^^^^^^^^^
  File "commands.py", line 1170, in cmd_architect
    return self._generic_chat_command(args, "architect")
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "commands.py", line 1191, in _generic_chat_command
    coder.run(user_msg)
  File "base_coder.py", line 875, in run
    self.run_one(with_message, preproc)
  File "base_coder.py", line 929, in run_one
    list(self.send_message(message))
  File "base_coder.py", line 1446, in send_message
    litellm_ex = LiteLLMExceptions()
                 ^^^^^^^^^^^^^^^^^^^
  File "exceptions.py", line 58, in __init__
    self._load()
  File "exceptions.py", line 61, in _load
    import litellm
  File "__init__.py", line 9, in <module>
    from litellm.llms.custom_httpx.http_handler import AsyncHTTPHandler, HTTPHandler
  File "http_handler.py", line 12, in <module>
    from litellm.litellm_core_utils.logging_utils import track_llm_api_timing
  File "logging_utils.py", line 7, in <module>
    from litellm.types.utils import (
  File "utils.py", line 37, in <module>
    from ..litellm_core_utils.core_helpers import map_finish_reason
  File "core_helpers.py", line 8, in <module>
    from litellm.types.llms.openai import AllMessageValues
  File "openai.py", line 26, in <module>
    from openai.types.chat.chat_completion_audio_param import ChatCompletionAudioParam
ModuleNotFoundError: No module named 'openai.types.chat.chat_completion_audio_param'



Please consider reporting this bug to help improve aider!
   ░^CError in sys.excepthook:ter/anthropic/claude-sonnet-4 browser? (Y/n)
Traceback (most recent call last):
  File "/nix/store/klks4569ic7ry1xq6p36z7rrpygqva0g-python3.12-aider-chat-0.84.0/lib/python3.12/site-packages/aider/report.py", line 151, in exception_handler
    report_github_issue(issue_text, title=title)
  File "/nix/store/klks4569ic7ry1xq6p36z7rrpygqva0g-python3.12-aider-chat-0.84.0/lib/python3.12/site-packages/aider/report.py", line 71, in report_github_issue
    confirmation = input(prompt).strip().lower()
                   ^^^^^^^^^^^^^
KeyboardInterrupt

Original exception was:
Traceback (most recent call last):
  File "/nix/store/klks4569ic7ry1xq6p36z7rrpygqva0g-python3.12-aider-chat-0.84.0/bin/.aider-wrapped", line 9, in <module>
    sys.exit(main())
             ^^^^^^
  File "/nix/store/klks4569ic7ry1xq6p36z7rrpygqva0g-python3.12-aider-chat-0.84.0/lib/python3.12/site-packages/aider/main.py", line 1154, in main
    coder.run()
  File "/nix/store/klks4569ic7ry1xq6p36z7rrpygqva0g-python3.12-aider-chat-0.84.0/lib/python3.12/site-packages/aider/coders/base_coder.py", line 882, in run
    self.run_one(user_message, preproc)
  File "/nix/store/klks4569ic7ry1xq6p36z7rrpygqva0g-python3.12-aider-chat-0.84.0/lib/python3.12/site-packages/aider/coders/base_coder.py", line 923, in run_one
    message = self.preproc_user_input(user_message)
              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/klks4569ic7ry1xq6p36z7rrpygqva0g-python3.12-aider-chat-0.84.0/lib/python3.12/site-packages/aider/coders/base_coder.py", line 912, in preproc_user_input
    return self.commands.run(inp)
           ^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/klks4569ic7ry1xq6p36z7rrpygqva0g-python3.12-aider-chat-0.84.0/lib/python3.12/site-packages/aider/commands.py", line 319, in run
    return self.do_run(command, rest_inp)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/klks4569ic7ry1xq6p36z7rrpygqva0g-python3.12-aider-chat-0.84.0/lib/python3.12/site-packages/aider/commands.py", line 291, in do_run
    return cmd_method(args)
           ^^^^^^^^^^^^^^^^
  File "/nix/store/klks4569ic7ry1xq6p36z7rrpygqva0g-python3.12-aider-chat-0.84.0/lib/python3.12/site-packages/aider/commands.py", line 1170, in cmd_architect
    return self._generic_chat_command(args, "architect")
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/klks4569ic7ry1xq6p36z7rrpygqva0g-python3.12-aider-chat-0.84.0/lib/python3.12/site-packages/aider/commands.py", line 1191, in _generic_chat_command
    coder.run(user_msg)
  File "/nix/store/klks4569ic7ry1xq6p36z7rrpygqva0g-python3.12-aider-chat-0.84.0/lib/python3.12/site-packages/aider/coders/base_coder.py", line 875, in run
    self.run_one(with_message, preproc)
  File "/nix/store/klks4569ic7ry1xq6p36z7rrpygqva0g-python3.12-aider-chat-0.84.0/lib/python3.12/site-packages/aider/coders/base_coder.py", line 929, in run_one
    list(self.send_message(message))
  File "/nix/store/klks4569ic7ry1xq6p36z7rrpygqva0g-python3.12-aider-chat-0.84.0/lib/python3.12/site-packages/aider/coders/base_coder.py", line 1446, in send_message
    litellm_ex = LiteLLMExceptions()
                 ^^^^^^^^^^^^^^^^^^^
  File "/nix/store/klks4569ic7ry1xq6p36z7rrpygqva0g-python3.12-aider-chat-0.84.0/lib/python3.12/site-packages/aider/exceptions.py", line 58, in __init__
    self._load()
  File "/nix/store/klks4569ic7ry1xq6p36z7rrpygqva0g-python3.12-aider-chat-0.84.0/lib/python3.12/site-packages/aider/exceptions.py", line 61, in _load
    import litellm
  File "/nix/store/hmzwg0x947ricxni9vmi8gplgq3p5fmz-python3.12-litellm-1.69.0/lib/python3.12/site-packages/litellm/__init__.py", line 9, in <module>
    from litellm.llms.custom_httpx.http_handler import AsyncHTTPHandler, HTTPHandler
  File "/nix/store/hmzwg0x947ricxni9vmi8gplgq3p5fmz-python3.12-litellm-1.69.0/lib/python3.12/site-packages/litellm/llms/custom_httpx/http_handler.py", line 12, in <module>
    from litellm.litellm_core_utils.logging_utils import track_llm_api_timing
  File "/nix/store/hmzwg0x947ricxni9vmi8gplgq3p5fmz-python3.12-litellm-1.69.0/lib/python3.12/site-packages/litellm/litellm_core_utils/logging_utils.py", line 7, in <module>
    from litellm.types.utils import (
  File "/nix/store/hmzwg0x947ricxni9vmi8gplgq3p5fmz-python3.12-litellm-1.69.0/lib/python3.12/site-packages/litellm/types/utils.py", line 37, in <module>
    from ..litellm_core_utils.core_helpers import map_finish_reason
  File "/nix/store/hmzwg0x947ricxni9vmi8gplgq3p5fmz-python3.12-litellm-1.69.0/lib/python3.12/site-packages/litellm/litellm_core_utils/core_helpers.py", line 8, in <module>
    from litellm.types.llms.openai import AllMessageValues
  File "/nix/store/hmzwg0x947ricxni9vmi8gplgq3p5fmz-python3.12-litellm-1.69.0/lib/python3.12/site-packages/litellm/types/llms/openai.py", line 26, in <module>
    from openai.types.chat.chat_completion_audio_param import ChatCompletionAudioParam
ModuleNotFoundError: No module named 'openai.types.chat.chat_completion_audio_param'
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.32, NixOS, 25.11 (Xantusia), 25.11.20250607.3e3afe5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/syvnmj3hhckkbncm94kfkbl76qsdqqj3-source`

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/416354
