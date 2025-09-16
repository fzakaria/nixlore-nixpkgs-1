From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.qiskit*: update qiskit and remove deprecated packages
Date: Tue, 16 Sep 2025 20:03:35 +0000
Message-ID: <357208.rc2353533451@nixpkgs.nixlore.dev>
In-Reply-To: <357208.rc2352895034@nixpkgs.nixlore.dev>
References: <357208@nixpkgs.nixlore.dev> <357208.rc2352895034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357208#discussion_r2353533451
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qiskit/default.nix b/pkgs/development/python-modules/qiskit/default.nix
> @@ -1,77 +1,109 @@
> [...]
> +  ++ lib.optionals withCspLayoutPass cspLayoutPackages;
>  
>    pythonImportsCheck = [
>      "qiskit"
> -    "qiskit.circuit"
> -    "qiskit.ignis"
> -    "qiskit.providers.aer"
> -    "qiskit.providers.ibmq"

Due to the restructuring in qiskit, these are now deprecated or replaced by other packages. I've re-added `qiskit.circuit` and added `qiskit.providers.basic_provider` to `pythonImportsCheck`.
