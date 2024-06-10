From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-webui: 0.2.5 -> 0.3.2
Date: Mon, 10 Jun 2024 14:41:39 +0000
Message-ID: <318755.c2158554603@nixpkgs.nixlore.dev>
In-Reply-To: <318755@nixpkgs.nixlore.dev>
References: <318755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318755#issuecomment-2158554603
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

might be a fluke since it was in a test 
```
Successfully built langchain_core-0.2.1-py3-none-any.whl
Finished creating a wheel...
/build/source/libs/core/dist /build/source/libs/core
Unpacking to: unpacked/langchain_core-0.2.1...OK
Repacking wheel as ./langchain_core-0.2.1-py3-none-any.whl...creating './langchain_core-0.2.1-py3-none-any.whl' and adding 'un>
adding 'langchain_core/__init__.py'
adding 'langchain_core/agents.py'
adding 'langchain_core/caches.py'
adding 'langchain_core/chat_history.py'
adding 'langchain_core/chat_loaders.py'
adding 'langchain_core/chat_sessions.py'
adding 'langchain_core/env.py'
adding 'langchain_core/exceptions.py'
adding 'langchain_core/globals.py'
adding 'langchain_core/memory.py'
adding 'langchain_core/prompt_values.py'
adding 'langchain_core/py.typed'
adding 'langchain_core/retrievers.py'
adding 'langchain_core/stores.py'
adding 'langchain_core/structured_query.py'
adding 'langchain_core/sys_info.py'
adding 'langchain_core/tools.py'
adding 'langchain_core/vectorstores.py'
adding 'langchain_core/_api/__init__.py'
adding 'langchain_core/_api/beta_decorator.py'
adding 'langchain_core/_api/deprecation.py'
adding 'langchain_core/_api/internal.py'
adding 'langchain_core/_api/path.py'
adding 'langchain_core/beta/__init__.py'
adding 'langchain_core/beta/runnables/__init__.py'
adding 'langchain_core/beta/runnables/context.py'
adding 'langchain_core/callbacks/__init__.py'
adding 'langchain_core/callbacks/base.py'
adding 'langchain_core/callbacks/file.py'
...skipping...
            "passthrough": RunnablePassthrough(),
        }
    
        stream = chain.stream({"question": "What is your name?"})
    
        final_value = None
        streamed_chunks = []
        for chunk in stream:
            streamed_chunks.append(chunk)
            if final_value is None:
                final_value = chunk
            else:
                final_value += chunk
    
>       assert streamed_chunks[0] in [
            {"passthrough": prompt.invoke({"question": "What is your name?"})},
            {"llm": "i"},
            {"chat": AIMessageChunk(content="i")},
        ]
E       AssertionError: assert {'chat': AIMessageChunk(content='i', id='run-ced90791-e3fa-4398-8ab7-35b3d95acb24')} in [{'pass>

tests/unit_tests/runnables/test_runnable.py:3263: AssertionError
=============================== warnings summary ===============================
tests/unit_tests/prompts/test_few_shot.py:25
tests/unit_tests/prompts/test_few_shot.py:25
tests/unit_tests/prompts/test_few_shot.py:25
tests/unit_tests/prompts/test_few_shot.py:25
tests/unit_tests/prompts/test_few_shot.py:25
tests/unit_tests/prompts/test_few_shot.py:25
tests/unit_tests/prompts/test_few_shot.py:25
tests/unit_tests/prompts/test_few_shot.py:25
  /build/source/libs/core/tests/unit_tests/prompts/test_few_shot.py:25: PytestRemovedIn9Warning: Marks applied to fixtures hav>
  See docs: https://docs.pytest.org/en/stable/deprecations.html#applying-a-mark-to-a-fixture-function
  ```
