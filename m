From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] otb: include legacy vcl header file
Date: Mon, 02 Jun 2025 09:18:21 +0000
Message-ID: <410844.c2929617492@nixpkgs.nixlore.dev>
In-Reply-To: <410844@nixpkgs.nixlore.dev>
References: <410844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410844#issuecomment-2929617492
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

During test builds of OTB on different machines, we observed a non-deterministic failure in the automatically generated file OTBMosaicHeaderTest1.cxx. The issue is caused by differing header include orders depending on the filesystem behavior (e.g., btrfs vs ext4). On some systems, the build fails with the following error:
`error: there are no arguments to 'vcl_sqrt' that depend on a template parameter`
which means vcl_sqrt should be declared somewhere.

This happens because otbMosaicFunctors.h uses vcl_sqrt, which depends on the macro VNL_CONFIG_LEGACY_METHODS. This macro is defined (transitively) via:
`otbStreamingStatisticsMosaicFilter.h → itkArray.h → itkMacro.h`

If otbStreamingStatisticsMosaicFilter.h appears before otbMosaicFunctors.h in the generated file, the build succeeds. If not, the macro is not defined when otbMosaicFunctors.h is parsed, and the build fails. This is a classic case of non-deterministic builds due to:
1. Implicit dependencies between headers that are not explicitly #included;
2. File listing order differences across filesystems;
3. A build script generating source files by iterating over files in an undefined order.
