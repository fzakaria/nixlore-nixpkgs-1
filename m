From: "massix" <massix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onedriver: fix systemd service (closes #291608)
Date: Sun, 03 Mar 2024 16:21:06 +0000
Message-ID: <291642.rc1510324817@nixpkgs.nixlore.dev>
In-Reply-To: <291642.rc1510293072@nixpkgs.nixlore.dev>
References: <291642@nixpkgs.nixlore.dev> <291642.rc1510293072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291642#discussion_r1510324817
X-GitHub-Login: massix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onedriver/package.nix b/pkgs/by-name/on/onedriver/package.nix
> @@ -40,13 +40,18 @@ buildGoModule {
> [...]
>  
>      substituteInPlace $out/share/applications/onedriver.desktop \
>        --replace "/usr/bin/onedriver-launcher" "$out/bin/onedriver-launcher" \
>        --replace "/usr/share/icons" "$out/share/icons"
> +
> +    substituteInPlace $out/lib/systemd/user/onedriver@.service \
> +      --replace "/usr/bin/onedriver" "$out/bin/onedriver" \
> +      --replace "/usr/bin/fusermount" "${fuse}/bin/fusermount"

In the screenshot below you can see the `onedriver@.service` file I am currently using, the Launcher UI shows two drives mounted, the one I am using for testing is `OD`, added using the UI and correctly mounted after the authentification process.

![Screenshot from 2024-03-03 17-15-28](https://github.com/NixOS/nixpkgs/assets/585424/0836de9b-b301-42ec-b062-98cc8df6417e)



In the second screenshot here below I deactivated the OneDrive mount `OD` using the UI (hence it is using the `fusermount` defined in the `onedriver@.service` file) and as you can see it gets unmounted properly (it disappears from Nautilus, it is no longer shown in the `mount` list, ...). My guess is that since it's passing through systemd it does not need the suid. Indeed if I try to launch the `fusermount` bin in `${fuse}/bin/fusermount` I have a permission denied (and I have to pass from the wrapper as you mentioned).


![Screenshot from 2024-03-03 17-15-52](https://github.com/NixOS/nixpkgs/assets/585424/f0d3b576-af75-4501-b62f-6839a7bda793)
