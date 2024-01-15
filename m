From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.node-red.withNpmAndGcc does not work as expected, project support
Date: Mon, 15 Jan 2024 10:18:02 +0000
Message-ID: <280767.c1891804418@nixpkgs.nixlore.dev>
In-Reply-To: <280767@nixpkgs.nixlore.dev>
References: <280767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280767#issuecomment-1891804418
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Still, how would you deal with the [project feature](https://nodered.org/docs/user-guide/projects/) and its deps?

Oh yeah, I played with that a bit hoping it would be good, but I found that it was poorly implemented and you're better off making a systemd service that does a git commit and push on the service outside of node-red. I find that node-red is really good on its own, with the core nodes, and a few manually packaged nodes.

Giving node-red access to NPM means you can try to install any unreproducible node, and potentially break your installation.
Giving node-red access to git and ssh-keygen results in key management issues that are complex to solve with nix/jq/systemd since it doesn't give you methods of providing the keys and tries to do everything itself. The git interface is not complete or worth using IMO.

If you want to do these things, all you have to do is add do the path like you've already suggested in the original post, and this overriding/overlay ability via the Nix expression language is what Nix is good at. 

An easier way than patching the PATH of the package, for your own configuration is like this:

```nix
{ pkgs, ... }:
{
  systemd.services.node-red.path = with pkgs; [ git ssh-keygen ];
}
```

Adding these deps to the path in Nixpkgs just means we have more untested/untestable features that people might make issues about. And I know from experience with node-red that these features aren't that great.
