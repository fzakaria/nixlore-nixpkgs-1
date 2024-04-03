From: "jmastr" <jmastr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pulumi-resource-aws v6.28.1 (unstable)
Date: Wed, 03 Apr 2024 04:56:11 +0000
Message-ID: <300994.c2033529374@nixpkgs.nixlore.dev>
In-Reply-To: <300994@nixpkgs.nixlore.dev>
References: <300994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300994#issuecomment-2033529374
X-GitHub-Login: jmastr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I disconnect from my VPN:
```
> nmcli con d xyz.vpn         
Connection 'xyz.vpn' successfully deactivated (D-Bus active path: /org/freedesktop/NetworkManager/ActiveConnection/9)
```
Then I get your result:
```
> nix-prefetch-url https://api.pulumi.com/releases/plugins/pulumi-resource-aws-v6.28.1-linux-amd64.tar.gz
path is '/nix/store/b9j1adam9ym2cmqixygnk4f6fb17cg9j-pulumi-resource-aws-v6.28.1-linux-amd64.tar.gz'
1b98riamsayir5ram7l1gh4yd7hjf8jid9h6rb4bnw9mcw9fc5x7
```

So this ticket can be closed.

However I really wonder what NetworkManager does in the background and why it only happens with this package...
