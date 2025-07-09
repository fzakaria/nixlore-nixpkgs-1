From: "Henry-Hiles" <Henry-Hiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/forgejo: Can't bind built-in SSH server to privileged ports (< 1024, e.g. 22)
Date: Wed, 09 Jul 2025 16:28:38 +0000
Message-ID: <423795.c3053288726@nixpkgs.nixlore.dev>
In-Reply-To: <423795@nixpkgs.nixlore.dev>
References: <423795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423795#issuecomment-3053288726
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Oh, interesting, thanks. Is it worth changing a default? Like changing the default port, or doing this socket thing by default? It's not particularly user-friendly that the default SSH configuration (when enabled) throws an error.
>
> We default to using the host's `openssh` server with Forgejo, which in turn defaults to port `22` on NixOS. Using the built-in Forgejo ssh server on NixOS is, as far as I can tell, fairly uncommon. Those that do opt to go that route, likely have to move their existing `openssh` server away from port `22` to make room or use an unprivileged port.
>
> Changing the default for the built-in ssh server isn't as straight forward as one might assume because of the spaghetti of default and fallback values in Forgejo's configuration itself.
>
> Small recap: [#306457](https://github.com/NixOS/nixpkgs/pull/306457) from a year ago revisited binding to privileged ports among some other fixups. The fixups landed in [#364703](https://github.com/NixOS/nixpkgs/pull/364703) eventually, but we deferred the privileged ports discussion because the scope got out of hand quick. There are a lot of possible configuration combinations that may result in Forgejo trying to bind on a privileged port. For an inconclusive list of some of them, see [#306457 (comment)](https://github.com/NixOS/nixpkgs/pull/306457#discussion_r1592984395).
>
> For the SSH server specifically, the following quote from there is important:
>
> > For SSH, `server.SSH_LISTEN_PORT` defaults to whatever `server.SSH_PORT` is (which is UI-only) and only applies when `server.START_SSH_SERVER` is true and `server.DISABLE_SSH` is false (I think).
>
> We currently only set `server.SSH_PORT` to `22` explicitly, not because we need to, but to provide some self-documentation within the option reference itself. `server.SSH_PORT` already defaults to `22` if unset in Forgejo itself. The issue then comes with `server.SSH_LISTEN_PORT` defaulting to `server.SSH_PORT` (even if unset), but `server.SSH_LISTEN_PORT` is gated behind `server.START_SSH_SERVER`.
>
> If we changed `server.SSH_PORT` to `2222` (which is currently listed as example for that option), we would break all user-facing SSH URLs when using `openssh` with Forgejo (which is the default). We also can't just default `server.SSH_PORT` to `config.services.openssh.ports` because that is a list of ports, not strictly a single port. And that value would make no sense if you'd used the built-in Forgejo ssh server anyway.
>
> We also can't assert or warn users about this at eval time without unreasonable amounts of efforts and additional complexity.
>
> And finally, NixOS services not being able to bind to privileged ports is surprisingly common and easy to work around.
>
> For example, one can add `CAP_NET_BIND_SERVICE` to `systemd.services.<name>.serviceConfig.AmbientCapabilities` and `.CapabilityBoundingSet`, or use your Firewall to redirect from a privileged port to some unprivileged port. Or, in case of Forgejo, use systemd sockets in an unusually user-friendly way (this is not how systemd socket support is usually implemented in software), even if arguably not documented well (neither upstream nor in NixOS, but I can assure you it's reliable).
>
> So, I don't know if this is worth expanding the module for. It opens a whole bag of worms, sadly.
>
> May I ask what made you use the built-in Forgejo ssh server instead of your existing likely-already-running openssh one?

Hmm interesting, thank you for this in depth explaination. FYI I did try the `CAP_NET_BIND_SERVICE`, but it had no effect for me. Not sure why. As for why I use the built-in forgejo SSH server, I don't know. Can I just use the system openssh one and have the git user be authenticated with user's SSH keys? I didn't know this was a thing. Obviously only I should be able to SSH to a CLI, but anyone with an SSH key on their forgejo account should be able to `git push` / `git pull` to a repo. I'd greatly appreciate a reply, thanks!
