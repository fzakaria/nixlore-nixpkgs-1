From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.chromadb: 0.5.7 -> 0.5.11
Date: Wed, 02 Oct 2024 23:15:34 +0000
Message-ID: <345372.c2389960777@nixpkgs.nixlore.dev>
In-Reply-To: <345372@nixpkgs.nixlore.dev>
References: <345372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345372#issuecomment-2389960777
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out that the langchain repo's integration tests fail the same way outside nixos:
```sh
        # Assert that the updated document is returned by the search
        assert output == [Document(page_content=updated_content, metadata={"page": "0"})]
    
>       assert new_embedding == embedding.embed_documents([updated_content])[0]
E       ValueError: The truth value of an array with more than one element is ambiguous. Use a.any() or a.all()

tests/integration_tests/test_vectorstores.py:257: ValueError
======================================================================= warnings summary ========================================================================
tests/integration_tests/test_vectorstores.py::test_chroma_async
  /Users/seclark/development/langchain/.devenv/state/venv/lib/python3.11/site-packages/_pytest/python.py:148: PytestUnhandledCoroutineWarning: async def functions are not natively supported and have been skipped.
  You need to install a suitable plugin for your async framework, for example:
    - anyio
    - pytest-asyncio
    - pytest-tornasync
    - pytest-trio
    - pytest-twisted
    warnings.warn(PytestUnhandledCoroutineWarning(msg.format(nodeid)))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
====================================================================== slowest 5 durations ======================================================================
0.07s call     tests/integration_tests/test_vectorstores.py::test_chroma
0.03s call     tests/integration_tests/test_vectorstores.py::test_chroma_with_persistence
0.01s call     tests/integration_tests/test_vectorstores.py::test_chroma_update_document
0.01s call     tests/integration_tests/test_vectorstores.py::test_reset_collection
0.01s call     tests/integration_tests/test_vectorstores.py::test_chroma_search_filter_with_scores
==================================================================== short test summary info ====================================================================
FAILED tests/integration_tests/test_vectorstores.py::test_chroma_update_document - ValueError: The truth value of an array with more than one element is ambiguous. Use a.any() or a.all()
====================================================== 1 failed, 24 passed, 4 skipped, 1 warning in 0.78s =======================================================
```

I'm willing to call `test_chroma_update_document` a bad test and plan on disabling it.
