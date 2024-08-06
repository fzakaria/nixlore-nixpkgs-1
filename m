From: "Pleune" <Pleune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update pyside2/shiboken2 and sip4 to Python 3.12
Date: Tue, 06 Aug 2024 18:16:59 +0000
Message-ID: <327976.rc1705940669@nixpkgs.nixlore.dev>
In-Reply-To: <327976.rc1699621438@nixpkgs.nixlore.dev>
References: <327976@nixpkgs.nixlore.dev> <327976.rc1699621438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327976#discussion_r1705940669
X-GitHub-Login: Pleune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sip/4.x.nix b/pkgs/development/python-modules/sip/4.x.nix
> @@ -39,11 +45,6 @@ buildPythonPackage rec {
>  
>    enableParallelBuilding = true;
>  
> -  pythonImportsCheck = [

I did some more investigating, and this appears to be an upstream bug that is present even in the sip4 version from ubuntu 24.04. python will segfault on exit after importing sip. Here is that reproduced on my fresh ubuntu install: 
![image](https://github.com/user-attachments/assets/0d50595d-3871-491d-ae0a-a3caba57117e)

Perhaps this is related: https://www.riverbankcomputing.com/pipermail/pyqt/2023-January/045094.html 

In my opinion, we this is still better than no support for python3.12. The package works perfectly fine until exiting, so at least dependent software will function. Perhaps in another PR we can fix this bug, but honestly, I would hope that sip4 will become much less relevant soon anyways.

@gador let me know if you disagree.
