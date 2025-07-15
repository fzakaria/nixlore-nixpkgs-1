From: "phodina" <phodina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Depthaiv3 alpha15
Date: Tue, 15 Jul 2025 15:36:25 +0000
Message-ID: <402019.rc2207866953@nixpkgs.nixlore.dev>
In-Reply-To: <402019.rc2197796190@nixpkgs.nixlore.dev>
References: <402019@nixpkgs.nixlore.dev> <402019.rc2197796190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402019#discussion_r2207866953
X-GitHub-Login: phodina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcap/package.nix b/pkgs/by-name/mc/mcap/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    owner = "foxglove";
> +    repo = "mcap";
> +    rev = "releases/mcap-cli/v${finalAttrs.version}";
> +    hash = "sha256-1NJ50dgbizOSl0ZMoqmuQxHc7Ca5JgS1bJ7tREDaKIU=";
> +    fetchSubmodules = true;
> +  };
> +
> +  sourceRoot = "source/cpp";

Does not really work:
```
-  sourceRoot = "source/cpp";
+  sourceRoot = "${finalAttrs.src.name}/source/cpp";

error: builder for '/nix/store/lvj1jijfj3zjh2gfzj5dzkv97cdcha2b-mcap-0.0.53.drv' failed with exit code 1;
       last 4 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/fq8n92p2xw6rnbnkmfmp3m6379dvwdaq-source
       > source root is source/source/cpp
       > chmod: cannot access 'source/source/cpp': No such file or directory
       For full logs, run:
         nix log /nix/store/lvj1jijfj3zjh2gfzj5dzkv97cdcha2b-mcap-0.0.53.drv
```
