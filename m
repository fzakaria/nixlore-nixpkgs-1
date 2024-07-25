From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatbuffers: 23.5.26 -> 24.3.25
Date: Thu, 25 Jul 2024 18:09:56 +0000
Message-ID: <294072.c2251115526@nixpkgs.nixlore.dev>
In-Reply-To: <294072@nixpkgs.nixlore.dev>
References: <294072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294072#issuecomment-2251115526
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`onnxruntime` is broken by this:
```
/build/source/onnxruntime/core/flatbuffers/schema/ort.fbs.h:11:41: error: static assertion failed: Non-compatible flatbuffers version included
   11 | static_assert(FLATBUFFERS_VERSION_MAJOR == 23 &&
/build/source/onnxruntime/core/flatbuffers/schema/ort.fbs.h:11:41: note: the comparison reduces to '(24 == 23)'
```
/cc the staging-next PR #328673
