From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] certificate-ripper: init at 2.2.0
Date: Mon, 25 Dec 2023 19:22:08 +0000
Message-ID: <276299.c1869092532@nixpkgs.nixlore.dev>
In-Reply-To: <276299@nixpkgs.nixlore.dev>
References: <276299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276299#issuecomment-1869092532
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> By the way I notcied in the package.nix file you are building the project, to create a jar file which you in return use to create a wrapper. However I am not able to understand why you are doing that, maybe I am just not yet that familar with the nix package build scripts. But why not just use the native executables which are available in the release section of the projects itself? See here: https://github.com/Hakky54/certificate-ripper/releases/tag/2.2.0 In that way you don't need java, maven or the jar wrapper.

Packaging prebuilt binaries is a thing one should, if possible, avoid on nixpkgs. This allows us to more properly manage dependencies, run unit tests, and there might also be an issue of transparency when using prebuilt stuff.

How does your prebuilt executable not need java? Does it bundle the JRE inside the executable?

If that's the case that would mean that you'll have two times the used storage, if you already have another java application installed.
