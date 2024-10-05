From: "dec05eba" <dec05eba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] {nixos/gpu-screen-recorder,gpu-screen-recorder{-,gtk}}: update to 4.1.11, remove `cap_sys_nice`
Date: Sat, 05 Oct 2024 20:20:23 +0000
Message-ID: <339874.rc1788687308@nixpkgs.nixlore.dev>
In-Reply-To: <339874.patch.7b69d089ca4c@nixpkgs.nixlore.dev>
References: <339874@nixpkgs.nixlore.dev> <339874.patch.7b69d089ca4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339874#discussion_r1788687308
X-GitHub-Login: dec05eba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/gpu-screen-recorder.nix b/nixos/modules/programs/gpu-screen-recorder.nix
> @@ -34,6 +40,36 @@ in {
>        capabilities = "cap_sys_nice+ep";

I mentioned this in another ongoing pull request but I forgot to mention here. Can you remove this cap_sys_nice section? This breaks desktop portal capture which is a new capture option and this pull request updates to a version that supports that. It was commented out in gpu screen recorder installer script too explaining why: https://git.dec05eba.com/gpu-screen-recorder/tree/extra/meson_post_install.sh#n7
