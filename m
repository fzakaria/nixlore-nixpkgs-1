From: "dec05eba" <dec05eba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gpu-screen-recorder-ui: init at 1.12.2
Date: Sun, 17 Aug 2025 12:09:26 +0000
Message-ID: <369574.c3194343946@nixpkgs.nixlore.dev>
In-Reply-To: <369574@nixpkgs.nixlore.dev>
References: <369574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369574#issuecomment-3194343946
X-GitHub-Login: dec05eba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@VeilSilence That happens if `gpu-screen-recorder` has capabilities incorrectly set. In this case it's likely because it has `cap_sys_nice` set (with setcap) (desktop portal doesn't work for applications with `cap_sys_nice` set). `gpu-screen-recorder` shouldn't have any capabilities set. The nix pkg might have incorrect setup for that or you may have added that capability yourself.
