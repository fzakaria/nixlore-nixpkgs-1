From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] langchain{-community,core,text-splitters}: update
Date: Sat, 07 Sep 2024 10:55:46 +0000
Message-ID: <340049.c2335151084@nixpkgs.nixlore.dev>
In-Reply-To: <340049@nixpkgs.nixlore.dev>
References: <340049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340049#issuecomment-2335151084
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got some issues with langchain:

```
        >
┃        > tests/unit_tests/test_imports.py::test_import_all
┃        >   /build/source/libs/langchain/tests/unit_tests/test_imports.py:24: LangChainPendingDeprecationWarning: langchain.indexes.prompts will be removed in the future.If you're relying on these prompts, please open an issue on GitHub to explain your use case.
┃        >     mod = importlib.import_module(module_name)
┃        >
┃        > tests/unit_tests/utils/test_openai_functions.py::test_convert_pydantic_to_openai_function
┃        >   /build/source/libs/langchain/tests/unit_tests/utils/test_openai_functions.py:12: LangChainDeprecationWarning: The function `convert_pydantic_to_openai_function` was deprecated in LangChain 0.1.16 and will be removed in 1.0. Use langchain_core.utils.functi…
┃        >     actual = convert_pydantic_to_openai_function(Data)
┃        >
┃        > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
┃        > --------------------------- snapshot report summary ----------------------------
┃        > 1 snapshot passed.
┃        > ============================= slowest 5 durations ==============================
┃        > 1.81s call     tests/unit_tests/test_imports.py::test_import_all
┃        > 0.44s call     tests/unit_tests/indexes/test_indexing.py::test_cleanup_with_different_batchsize
┃        > 0.18s call     tests/unit_tests/agents/test_agent.py::test_runnable_with_multi_action_per_step
┃        > 0.12s call     tests/unit_tests/smith/evaluation/test_runner_utils.py::test_arun_on_dataset
┃        > 0.12s call     tests/unit_tests/test_imports.py::test_import_all_using_dir
┃        > =========================== short test summary info ============================
┃        > FAILED tests/unit_tests/retrievers/document_compressors/test_chain_filter.py::test_llm_chain_filter - AssertionError: assert [Document(metadata={'a': 1}, page_content='Candlepin bowling is popular in New England.'), Document(metadata={'c': 3}, page_content=…
┃        >
┃        >   At index 1 diff: Document(metadata={'c': 3}, page_content='The moon is round.') != Document(metadata={'b': 2}, page_content='Candlepin bowling balls are smaller.')
┃        >
┃        >   Full diff:
┃        >     [
┃        >         Document(metadata={'a': 1}, page_content='Candlepin bowling is popular in New England.'),
┃        >   -     Document(metadata={'b': 2}, page_content='Candlepin bowling balls are smaller.'),
┃        >   +     Document(metadata={'c': 3}, page_content='The moon is round.'),
┃        >     ]
┃        > ==== 1 failed, 593 passed, 96 skipped, 12 deselected, 32 warnings in 8.31s =====
┃        For full logs, run 'nix log /nix/store/c83xklb3z7l0jqwrikrrwfaqq2q2py1z-python3.12-langchain-0.2.16.drv'.
┣━ Dependency Graph:
┃
```
