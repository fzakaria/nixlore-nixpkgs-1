From: "jaoreir" <jaoreir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unityhub: FontAsset.cs and Liberation Sans Do Not Exist
Date: Mon, 02 Jun 2025 16:27:56 +0000
Message-ID: <412803.c2931493925@nixpkgs.nixlore.dev>
In-Reply-To: <412803@nixpkgs.nixlore.dev>
References: <412803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412803#issuecomment-2931493925
X-GitHub-Login: jaoreir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that this currently also happens with unity editor version 6000.1.2f1.
From my experience this happens with basically any version of the unity editor.

I once found a workaround by using `steam-run` to run the editor executable and pass in the project path. If it launches that way the font issue would be fixed.
Something like this: `steam-run "$HOME/Unity/Hub/Editor/6000.1.2f1/Editor/Unity -projectPath "$PROJECT_PATH"`

But I could not replicate this workaround right now, because the editor would keep spawning a new `unityhub` instance and prompt me to login, and then crash after a few seconds. Any unityhub instance launched by the browser would not be wrapped in `steam-run`, so editors launched by it would also not have the workaround in effect.

The login credentials don't seem to be shared between the normally launched `unityhub` instances and the `steam-run` wrapped instances, so even if I login first, quit `unityhub`, and `steam-run` launch the project, it would still ask me to login again.
