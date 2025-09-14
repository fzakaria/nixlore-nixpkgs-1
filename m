From: "lucascool12" <lucascool12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foks: init at 0.1.7
Date: Sun, 14 Sep 2025 06:04:09 +0000
Message-ID: <424406.c3289249320@nixpkgs.nixlore.dev>
In-Reply-To: <424406@nixpkgs.nixlore.dev>
References: <424406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424406#issuecomment-3289249320
X-GitHub-Login: lucascool12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, it seems this build of foks is missing the `git-remote-foks` symbolic link (as said [here](https://github.com/foks-proj/go-foks/tree/9d99188f8a9eb76bf70b5a0b4a85306dcf088cdc?tab=readme-ov-file#build-the-client-to-test-against-live-alpha-prod-data) in the README).
I suggest adding something like this:
```nix
{
  postInstall = ''
    ln -s $out/bin/{foks,git-remote-foks}
  '';
}
```
