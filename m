From: "ShadowRZ" <ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kotlin: 2.0.0 -> 2.0.21, jetbrains.idea-community-src: 2024.1 -> 2024.3.1, jetbrains.pycharm-community-src: 2024.1 -> 2024.3
Date: Fri, 06 Dec 2024 11:30:35 +0000
Message-ID: <360031.rc1873117247@nixpkgs.nixlore.dev>
In-Reply-To: <360031.rc1872998307@nixpkgs.nixlore.dev>
References: <360031@nixpkgs.nixlore.dev> <360031.rc1872998307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360031#discussion_r1873117247
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/source/build_maven.py b/pkgs/applications/editors/jetbrains/source/build_maven.py
> @@ -41,14 +42,12 @@ def add_libraries(root_path: str, hashes: list[dict[str, str]], projects_to_proc
> [...]
> -        for module in entry["modules"]["module"]:
> -            projects_to_process.append(module["@filepath"])
> +    for module in modules_xml["project"]["component"]["modules"]["module"]:
> +        projects_to_process.append(module["@filepath"])
>  
>  
>  def add_iml(path: str, hashes: list[dict[str, str]], projects_to_process: list[str]):
> +    print(path)

Cleaned up.
