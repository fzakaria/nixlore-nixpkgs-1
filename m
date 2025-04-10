From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/selinux: init
Date: Thu, 10 Apr 2025 15:40:37 +0000
Message-ID: <396177.c2794288901@nixpkgs.nixlore.dev>
In-Reply-To: <396177@nixpkgs.nixlore.dev>
References: <396177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396177#issuecomment-2794288901
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've started looking into the policy installation problem. There's a very good chance that baking them will just work. The method would have to be to produce a squashfs image inside a derivation. You utilize `-p out` to set the path to place everything in as `out`. It will produce this error `Error obtaining file context handle: Permission denied` but `errno` will be 0 which means the derivation will continue to build. We just have to figure out loading it in stage 2.
