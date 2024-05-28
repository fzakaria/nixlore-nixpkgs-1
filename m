From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Teleport unable to find getent binary
Date: Tue, 28 May 2024 16:17:33 +0000
Message-ID: <315389.c2135642781@nixpkgs.nixlore.dev>
In-Reply-To: <315389@nixpkgs.nixlore.dev>
References: <315389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315389#issuecomment-2135642781
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds like we need to add `getent` into Teleport's PATH, either only for the Teleport systemd service, or for the `teleport` binary. We already do a similar thing for `tsh` https://github.com/NixOS/nixpkgs/blob/c01818d57c9d47b9d9b85ab84b5dc04e6c830d63/pkgs/servers/teleport/generic.nix#L163

Could you test with:

```nix
systemd.services.teleport.path = [ pkgs.getent ];
```

and verify that it helps?

There's a few other external binaries that Teleport calls if you're using the [host user creation](https://goteleport.com/docs/server-access/guides/host-user-creation/) feature, so we might want to include those as well. https://github.com/gravitational/teleport/blob/631c1fcae219d8f33b119059b70a27638a0da470/lib/utils/host/hostusers.go
