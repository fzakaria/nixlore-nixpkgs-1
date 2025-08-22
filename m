From: "FabianRig" <FabianRig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] technitium-dns-server: fix inaccessible state directory
Date: Fri, 22 Aug 2025 10:30:43 +0000
Message-ID: <383225.c3213891154@nixpkgs.nixlore.dev>
In-Reply-To: <383225@nixpkgs.nixlore.dev>
References: <383225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383225#issuecomment-3213891154
X-GitHub-Login: FabianRig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Chiming in here as I ran in to this problem and was able to fix by clearing `BindPaths` on 25.05 and copy the state data over from a Technitium pkg I had maintained in the past.
> 
> ```
>   systemd.services.technitium-dns-server.serviceConfig = {
>     BindPaths = lib.mkForce [];
>   };
> ```

Thanks for letting us know! What I don't understand right now: Existing installations seem to work, new installations don't. If we introduce a "fix", is what @corngood suggested enough or do we break existing installations?
