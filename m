From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: name and consolidate use of fixups pattern
Date: Wed, 07 May 2025 21:57:39 +0000
Message-ID: <404973.rc2078550401@nixpkgs.nixlore.dev>
In-Reply-To: <404973.rc2078390336@nixpkgs.nixlore.dev>
References: <404973@nixpkgs.nixlore.dev> <404973.rc2078390336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404973#discussion_r2078550401
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/fixups/default.nix b/pkgs/development/cuda-modules/fixups/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +in
> +foldlAttrs (
> +  acc: fileName: fileType:
> +  acc
> +  // optionalAttrs (fileType == "directory") {
> +    ${fileName} = mkFixups (./. + "/${fileName}");
> +  }
> +) { } (readDir ./.)

![image](https://github.com/user-attachments/assets/0ba1a241-0b23-4226-820f-c14cfd947ab8)

Maintaining "overrides" for code-generated packages is a standard practice, and all of these overrides are functions of package sets, not just `finalAttrs: prevAttrs:`. The difference is you split `overrides.nix` into multiple files. I sort of see the point, that the files really contain "override constructors" which produce the actual "override functions", but what's heavier on the reader's brain, a new term, or the slight abuse of a very familiar term with a bunch of ready examples in the directory?
