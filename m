From: "ryota2357" <ryota2357@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pymupdf4llm: init at 0.0.17
Date: Fri, 23 May 2025 11:37:45 +0000
Message-ID: <409244.c2904146123@nixpkgs.nixlore.dev>
In-Reply-To: <409244@nixpkgs.nixlore.dev>
References: <409244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409244#issuecomment-2904146123
X-GitHub-Login: ryota2357
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How about using `pythonRelaxDeps`?

pymupdf4llm's version downgrade is necessary.
I added a test case (checkPhase). This test fails with >=0.0.19 (0.0.18 does not exist).
So, I think we don't need to use `pythonRelaxDeps`.

pymupdf4llm has pytests, but I did not use them because we need to patch the test code.

use pytests
```nix
nativeCheckInputs = [
  pytestCheckHook
];

checkInputs = with python.pkgs; [
  pytest-asyncio
  llama-index-core
];

enabledTestPaths = [
  "../tests"
];

preCheck = ''
  substituteInPlace ../tests/pymupdf4llm/llama_index/test_pdf_markdown_reader.py --replace \
    "from pymupdf4llm.pymupdf4llm.llama_index.pdf_markdown_reader import PDFMarkdownReader" \
    "from pymupdf4llm import LlamaMarkdownReader as PDFMarkdownReader"
  substituteInPlace ../tests/pymupdf4llm/llama_index/test_pdf_markdown_reader.py --replace \
    "PDF = \"input.pdf\"" \
    "PDF = \"../../examples/country-capitals/national-capitals.pdf\""
'';
```
