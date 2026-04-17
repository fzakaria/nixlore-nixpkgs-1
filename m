From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: move Kerberos support into a dedicated package
Date: Fri, 17 Apr 2026 05:20:43 +0000
Message-ID: <302688.c4265601929@nixpkgs.nixlore.dev>
In-Reply-To: <302688@nixpkgs.nixlore.dev>
References: <302688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302688#issuecomment-4265601929
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And what do I do with all the other programs that wrap OpenSSH, that don't have an environment variable to override it?

hmenke@, sorry this impacted your usecases. After 1y, which usecases do you have that are impacted by this?

I'm open to `pkgs.openssh` having Kerberos, but `services.openssh.package = pkgs.opensshWithoutKerberos`. That way the client would have Kerberos support, but the server wouldn't. This addresses the server security concerns, which keeping Kerberos support for applications that use the client. I've not thought through compatibility issues of this, but just an idea.
