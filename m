From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ente-auth: init at 4.0.2
Date: Thu, 26 Sep 2024 05:27:20 +0000
Message-ID: <339059.c2375920913@nixpkgs.nixlore.dev>
In-Reply-To: <339059@nixpkgs.nixlore.dev>
References: <339059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339059#issuecomment-2375920913
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The libsecret error can be fixed by using the gnome-keyring (or I assume kwallet) module, not just the package.

I think we should make a module with `programs.ente-auth.enable` option that does `environment.systemPackages = [ ente-auth xdg-user-dirs ];` and `services.gnome.gnome-keyring.enable = true;`.
