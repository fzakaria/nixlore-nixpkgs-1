From: "crabdancing" <crabdancing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/open-webui: open-webui functions do not work if they require any deps outside of what the core app provides
Date: Fri, 04 Jul 2025 00:11:05 +0000
Message-ID: <422030.c3033983709@nixpkgs.nixlore.dev>
In-Reply-To: <422030@nixpkgs.nixlore.dev>
References: <422030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422030#issuecomment-3033983709
X-GitHub-Login: crabdancing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My first thought was to 1) to disable the `pip` stuff via a patch, and 2) to add a mechanism to allow the user to build whatever deps they think the functions need into their instance, thus allowing declarative deployment-time control of available packages from the perspective of the `function` code. Could also later expose an alternative package (via an override) that is prebuilt with a lot of common deps available at runtime, to avoid cache misses for small instances intended for common use cases.

How do we feel about that proposal?
