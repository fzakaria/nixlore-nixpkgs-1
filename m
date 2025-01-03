From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] python313Packages.pyzmq: disable flaky tests
Date: Fri, 03 Jan 2025 15:49:04 +0000
Message-ID: <367255.rc1901921156@nixpkgs.nixlore.dev>
In-Reply-To: <367255.rc1901411023@nixpkgs.nixlore.dev>
References: <367255@nixpkgs.nixlore.dev> <367255.rc1901411023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367255#discussion_r1901921156
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyzmq/default.nix b/pkgs/development/python-modules/pyzmq/default.nix
> @@ -63,6 +63,8 @@ buildPythonPackage rec {
>      rm -r zmq
>    '';
>  
> +  pytestFlagsArray = [ "-m 'not flaky'" ];

#347194 will leave `pytestFlagsArray` as is and introduce `pytestFlags` as the new, conforming interface. (The `pytestFlags` version will be `pytestFlags = [ "-m" "not flaky" ];`, and will require `__structuredAttrs = true` to keep the spaced argument from splitting.)

Due to historical reasons, `pytestFlagsArray` are string-concatenated and Bash-evaluated before appending to the command. Unfortunately, specifying it as a Bash array doesn't prevent such Bash-evaluating behaviour.
