From: "PapayaJackal" <PapayaJackal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openai-whisper-cpp: performance regression after upgrade to 24.11
Date: Thu, 21 Nov 2024 17:12:19 +0000
Message-ID: <357736.c2491818279@nixpkgs.nixlore.dev>
In-Reply-To: <357736@nixpkgs.nixlore.dev>
References: <357736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357736#issuecomment-2491818279
X-GitHub-Login: PapayaJackal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what I've gathered, it seems that the issue arises because Nix strips `-march=native`, as it's not deterministic. I've been diving deeper into this and believe that a combination of unsetting `GGML_NATIVE` and `GGML_NATIVE_DEFAULT`, or perhaps forcing `CMAKE_CROSSCOMPILING`, could be the solution. However, I haven't quite pinpointed the right combination or the best way to set this up yet. It looks like `cmakeFlags` isn't effective in this case since the package calls cmake from a Makefile

Do you think it would be helpful to reach out to the upstream to see if they have any insights or recommendations on the best way to ship a portable build with SIMD extensions enabled?
