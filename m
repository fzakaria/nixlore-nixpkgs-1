From: "ForgottenBeast" <ForgottenBeast@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vanguards: init at 0.3.1
Date: Mon, 27 Jan 2025 12:44:24 +0000
Message-ID: <377105.c2615664628@nixpkgs.nixlore.dev>
In-Reply-To: <377105@nixpkgs.nixlore.dev>
References: <377105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377105#issuecomment-2615664628
X-GitHub-Login: ForgottenBeast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To fix the circular import error, try: (`postPatch` is relevant here)
> 
> ```
> { python312Packages, fetchFromGitHub, lib }:
> python312Packages.buildPythonApplication rec {
>   pname = "vanguards";
>   version = "0.3.1";
> 
>   dependencies = [ python312Packages.stem ];
>   #tries to access the network during the tests, which fails
>   doCheck = false;
> 
>   src = fetchFromGitHub {
>     owner = "mikeperry-tor";
>     repo = pname;
>     rev = "8132fa0e556fbcbb3538ff9b48a2180c0c5e8fbd";
>     sha256 = "sha256-XauSTgoH6zXv2DXyX2lQc6gy6Ysm41fKnyuWZ3hj7kI=";
>   };
>   patches = [
>     ./python-3.12.patch
>     ./store-state-in-var-lib-tor.patch
>   ];
>   postPatch = ''
>     substituteInPlace src/vanguards/main.py --replace-fail \
>       'import stem.response.events' 'import stem.socket; import stem.control; import stem.response.events'
>   '';
> 
>   meta = {
>     maintainers = with lib.maintainers; [ ForgottenBeast ];
>     mainProgram = "vanguards";
>     license = lib.licenses.mit;
>     description = ''
>       Runs alongside tor and interacts with its control port
>       in order to protect and alert against guard node attacks on hidden services
>     '';
>   };
> }
> ```

thanks, that did it! I have never used substituteInPlace before
