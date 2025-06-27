From: "GKHWB" <GKHWB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin-tui:1.1.3->1.2.1
Date: Fri, 27 Jun 2025 17:53:19 +0000
Message-ID: <419402.c3013935819@nixpkgs.nixlore.dev>
In-Reply-To: <419402@nixpkgs.nixlore.dev>
References: <419402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419402#issuecomment-3013935819
X-GitHub-Login: GKHWB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So after testing and looking through some other packages that require writable $HOME dirs, writableTmpDirAsHomeHook also needs to go in installCheckInputs, but it can't be used with versionCheckHook at all since versionCheckHook apparently uses --ignore-environment, so unless there's a way to bypass the --ignore-environment with versionCheckHook I may have to write my own installCheckPhase
