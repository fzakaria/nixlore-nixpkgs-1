From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `awesome` is missing inputs
Date: Sun, 28 Jan 2024 19:13:33 +0000
Message-ID: <284596.c1913694231@nixpkgs.nixlore.dev>
In-Reply-To: <284596@nixpkgs.nixlore.dev>
References: <284596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284596#issuecomment-1913694231
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We are patching pkg-config to handle `Requires.private` more sensibly:

https://github.com/NixOS/nixpkgs/blob/a85f4d022e201a163366d5fb5e6b6f3472a2b7be/pkgs/development/tools/misc/pkg-config/default.nix#L15-L18

CMake appears to have a custom pkg-config implementation for dependency detection that does have this modification so it complains. But maybe that implementation is only used for info, since we have not seen any issues with it other than noisy build logs. Ideally, we would patch CMake to fix it.
