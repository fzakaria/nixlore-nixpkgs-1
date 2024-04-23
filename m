From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: leiningen always uses java from package 'jdk"
Date: Tue, 23 Apr 2024 12:51:07 +0000
Message-ID: <306267.c2072218107@nixpkgs.nixlore.dev>
In-Reply-To: <306267@nixpkgs.nixlore.dev>
References: <306267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306267#issuecomment-2072218107
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should be able to override jdk argument, with your desired java version, as long as it's compatible to leiningen. Be aware that this will result in a cache miss and you will need to build it on your machine.

So 
```nix
(pkgs.leinigen.override { jdk = pkgs.jdk19; })
```
It's handwritten on smartphone, so might need small adjustments, but that should override the jdk. Jdk19 should be replaced with the jdk you plan to use.

Idk leiningen, by I would also more suspect the JAVA_CMD few lines later to control the used java version, not the propagatedBuildInput.
