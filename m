From: "Titaniumtown" <Titaniumtown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wivrn: OpenXr software refuses to launch/render
Date: Mon, 17 Mar 2025 19:34:26 +0000
Message-ID: <387590.c2730622082@nixpkgs.nixlore.dev>
In-Reply-To: <387590@nixpkgs.nixlore.dev>
References: <387590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387590#issuecomment-2730622082
X-GitHub-Login: Titaniumtown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> After you start the WiVRn server, before you launch any programs (excluding wlx, that's fine) could you add `/lib/opencomposite` to the end of the path in openvrpaths and let me know if it works? (You may need to change the file to writable by owner) Ex:
> 
> {"runtime":["/nix/store/wvsqa52vacy43dlw5zb9zkgcf7hi0zmv-opencomposite-1.0.1473/lib/opencomposite"],"version":1}
> 
> I found that this allows OC to work which narrows down the issue to how WiVRn searches for it, even if the cmake flag is adjusted:
> 
> (lib.cmakeFeature "OPENCOMPOSITE_SEARCH_PATH" "${opencomposite}/lib/opencomposite")

@PassiveLemon This fixed it. Thank you. I was running across this issue for the past few days. Could a PR be opened with this?

My implementation: https://git.gardling.com/titaniumtown/dotfiles/commit/6437bd375a1a6cc8b65064d2b58b7da86d70cc9a
