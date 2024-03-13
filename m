From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] portablemc: init at 4.3.0
Date: Wed, 13 Mar 2024 18:26:43 +0000
Message-ID: <295652.c1995289537@nixpkgs.nixlore.dev>
In-Reply-To: <295652@nixpkgs.nixlore.dev>
References: <295652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295652#issuecomment-1995289537
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > It seems to be able to run older versions of minecraft fine, but I am not sure if it breaks modded APIs or not.
> 
> If the upstream says nothing, then just use the default :)

The original package would use java versions fetched on first-run (which doesn't work on NixOS). There is logic to use the local `java` command, but that logic originally checks for exact java version matches (it checks for the lowest supported JDK version for the selected mc version). I overrode that logic to blindly accept any version of java. It will just error anyways when running, and you can always override the `jre` value.
