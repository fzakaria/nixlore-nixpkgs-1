From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to run container jobs using `services.github-runners`
Date: Tue, 23 Apr 2024 23:01:49 +0000
Message-ID: <306373.c2073617746@nixpkgs.nixlore.dev>
In-Reply-To: <306373@nixpkgs.nixlore.dev>
References: <306373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306373#issuecomment-2073617746
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your suspicion sounds right. I'm not really sure how this works in a normal `container:` stanza outside of NixOS. I guess the GitHub Runner bind-mounts the necessary tools into the container?

In this case, it seems like it may be bind-mounting the Node.JS directory, but not the rest of its closure in the Nix store, so it fails to find shared libraries.

Maybe it'll work if you do this?

```yaml
    container:
      image: ubuntu:latest
      volumes:
        - /nix:/nix
```
