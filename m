From: "bjackman" <bjackman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/ddclient: race condition (in systemd?)
Date: Thu, 12 Feb 2026 10:17:56 +0000
Message-ID: <350408.c3889975310@nixpkgs.nixlore.dev>
In-Reply-To: <350408@nixpkgs.nixlore.dev>
References: <350408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350408#issuecomment-3889975310
X-GitHub-Login: bjackman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding a note from the thread above: this workaround seems to do the job for me:

```nix
  systemd.services.ddclient.after = [ "nss-user-lookup.target" ];
```

As I noted in the Discourse thread, based on my reading of the systemd docs, I don't think that is the "correct" fix though. I think it probably just hides the "real" ordering issue by delaying ddclient startup.
