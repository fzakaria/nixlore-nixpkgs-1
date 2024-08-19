From: "damhiya" <damhiya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coqPackages.MenhirLib: init at 20240715
Date: Mon, 19 Aug 2024 19:17:41 +0000
Message-ID: <334922.c2297270303@nixpkgs.nixlore.dev>
In-Reply-To: <334922@nixpkgs.nixlore.dev>
References: <334922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334922#issuecomment-2297270303
X-GitHub-Login: damhiya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
    defaultVersion =
      with lib.versions;
      lib.switch coq.coq-version [
        {
          case = range "8.12" "8.20";
          out = "20240715";
        }
        {
          case = range "8.7" "8.11";
          out = "20200624";
        }
      ] null;
```
Here, in the `pkgs/development/coq-modules/MenhirLib/default.nix`,  I used `defaultVersion` to make compcert to be built with appropriate version of `MenhirLib`, but this might not be a good practice since updating default version of `MenhirLib` may break `compcert`. Should I fix this?
