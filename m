From: "CHN-beta" <CHN-beta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plasma6: black screen with a cursor after login
Date: Tue, 28 May 2024 12:37:28 +0000
Message-ID: <315246.c2135115062@nixpkgs.nixlore.dev>
In-Reply-To: <315246@nixpkgs.nixlore.dev>
References: <315246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315246#issuecomment-2135115062
X-GitHub-Login: CHN-beta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have found the problem. Some theme packages (such as `utterly-nord-plasma`) contain a file named `nix-support/propagated-user-env-packages` whose content is some qt5 library pathes. If I add these theme packages into `environment.systemPackages`, the qt5 libraries listed in the file will also be added to the environment, causing a conflict with qt6 and plasma6.
Solution is to remove these packages from `environment.systemPackages`.
