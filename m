From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alcom: 1.8.2 -> 1.0.1
Date: Sat, 22 Feb 2025 23:13:46 +0000
Message-ID: <368786.c2676442759@nixpkgs.nixlore.dev>
In-Reply-To: <368786@nixpkgs.nixlore.dev>
References: <368786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368786#issuecomment-2676442759
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@anatawa12 Not entirely sure i can follow the if conditions perfectly. So let me just explain where it will end up and how a program can find the location. And you tell me if thats viable for the ALCOM side and if so i will make a Issue with all the details needed.

1. Location of a nix package binary is always /nix/store/hashOfPackageHere-nameOfPackageHere-versionOfPackageHere followed by the location of the of the file you want from the perspective of / aka root on a typical system. So in my case with the current version of the unityhub package from here, its `/nix/store/nd6blaxdglqamc6z265yj1lxcan6kh4h-unityhub-3.11.0/bin/unityhub`
2. Because of the structure, there is no static path in that sense
3. However the binary is included via PATH, so running `unityhub` from the terminal will run it.
4. I found the path of the binary with `whereis unityhub` which gave me the path from the first section.
5. At least for what i know, there is no wrapper script that will bring unityhub to a traditional place like /bin/unityhub
6. So from all i know the only way to interact with unityhub is by using the PATH or finding the path via whereis or equivalent logic/tools
