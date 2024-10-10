From: "Zocker1999NET" <Zocker1999NET@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/immich: fix .host option not working
Date: Thu, 10 Oct 2024 23:37:19 +0000
Message-ID: <347815.c2406227818@nixpkgs.nixlore.dev>
In-Reply-To: <347815@nixpkgs.nixlore.dev>
References: <347815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347815#issuecomment-2406227818
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ups, sorry for the premature PR. I assumed that my fix was working as I misread `http://[::1]:3001` in the latest log for `http://[::]:3001` & together with what I found in the Immich docs, I now assumed that my router VM was creating the connectivity issues. Now after finding my mistake & digging further in the Immich code, the current module implementation could be already working, assuming this is the affecting code:
https://github.com/immich-app/immich/blob/8daa8073ae3a8e69ba410d0184006915995bf6ad/server/src/workers/api.ts#L18

But nontheless I do not get Immich to listen to all interfaces instead of localhost (I want to avoid to hardcode the VM’s IP there). When I find success, I will update the docs of the module accordingly (but in a new PR).
