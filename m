From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bevy_skein: init at 0.1.4
Date: Mon, 07 Apr 2025 22:02:27 +0000
Message-ID: <396769.c2784730164@nixpkgs.nixlore.dev>
In-Reply-To: <396769@nixpkgs.nixlore.dev>
References: <396769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396769#issuecomment-2784730164
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  I especially don't like the fact that I can no longer use previously defined variables in the rest of the packet declaration. I will probably not do it this way again.

You can like this:
```
rustPlatform.buildRustPackage (finalAttrs: {
  pname = "bevy_skein";
  version = "0.1.3";

  src = fetchFromGitHub {
    owner = "rust-adventure";
    repo = "skein";
    tag = finalAttrs.version;
```
