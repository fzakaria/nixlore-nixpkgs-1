From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gotenberg: 8.9.1 -> 8.16.0; update and fix module options
Date: Fri, 25 Apr 2025 12:46:30 +0000
Message-ID: <379377.c2830335180@nixpkgs.nixlore.dev>
In-Reply-To: <379377@nixpkgs.nixlore.dev>
References: <379377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379377#issuecomment-2830335180
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gotenberg fails to build for me right now and upstream is already at 8.21.0. They have speed lol

```
gotenberg> Running phase: checkPhase
gotenberg> ok   github.com/gotenberg/gotenberg/v8/pkg/gotenberg 11.041s
gotenberg> ok   github.com/gotenberg/gotenberg/v8/pkg/modules/api       0.250s
gotenberg> ok   github.com/gotenberg/gotenberg/v8/pkg/modules/chromium  2.079s
gotenberg> ok   github.com/gotenberg/gotenberg/v8/pkg/modules/exiftool  1.668s
gotenberg> ok   github.com/gotenberg/gotenberg/v8/pkg/modules/libreoffice       0.010s
gotenberg> ok   github.com/gotenberg/gotenberg/v8/pkg/modules/libreoffice/api   26.643s
gotenberg> ok   github.com/gotenberg/gotenberg/v8/pkg/modules/libreoffice/pdfengine     0.008s
gotenberg> ok   github.com/gotenberg/gotenberg/v8/pkg/modules/logging   0.009s
gotenberg> --- FAIL: TestPdfCpu_Merge (0.02s)
gotenberg>     --- FAIL: TestPdfCpu_Merge/single_file_success (0.01s)
gotenberg>         pdfcpu_test.go:135: expected no error but got: merge PDFs with pdfcpu: unix process error: wait for unix process: exit status 1
gotenberg>     --- FAIL: TestPdfCpu_Merge/many_files_success (0.01s)
gotenberg>         pdfcpu_test.go:135: expected no error but got: merge PDFs with pdfcpu: unix process error: wait for unix process: exit status 1
gotenberg> --- FAIL: TestPdfCpu_Split (0.03s)
gotenberg>     --- FAIL: TestPdfCpu_Split/success_(intervals) (0.01s)
gotenberg>         pdfcpu_test.go:224: expected no error but got: split PDFs with pdfcpu: unix process error: wait for unix process: exit status 1
gotenberg>     --- FAIL: TestPdfCpu_Split/success_(pages) (0.01s)
gotenberg>         pdfcpu_test.go:224: expected no error but got: split PDFs with pdfcpu: unix process error: wait for unix process: exit status 1
gotenberg>     --- FAIL: TestPdfCpu_Split/success_(pages_&_unify) (0.00s)
gotenberg>         pdfcpu_test.go:224: expected no error but got: split PDFs with pdfcpu: unix process error: wait for unix process: exit status 1
gotenberg> FAIL
gotenberg> FAIL github.com/gotenberg/gotenberg/v8/pkg/modules/pdfcpu    0.059s
gotenberg> FAIL
```

The new configs with envs might be interesting for us https://github.com/gotenberg/gotenberg/releases/tag/v8.17.0
