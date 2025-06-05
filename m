From: "wgordon17" <wgordon17@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vllm
Date: Thu, 05 Jun 2025 17:11:00 +0000
Message-ID: <413831.c2945325076@nixpkgs.nixlore.dev>
In-Reply-To: <413831@nixpkgs.nixlore.dev>
References: <413831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413831#issuecomment-2945325076
X-GitHub-Login: wgordon17
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Although building with an overridden version didn't appear to help 😞 

```
    (
      (pkgs.vllm.overrideAttrs (old: rec {
        version = "0.9.0.1";
        src = pkgs.fetchFromGitHub {
          owner = "vllm-project";
          repo = "vllm";
          tag = "v${version}";
          hash = "sha256-gNe/kdsDQno8Fd6mo29feWmbyC0c2+kljlVxY4v7R9U=";
        };
      })).override { cudaSupport = true; }
    )
```
