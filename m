From: "Liamolucko" <Liamolucko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] muvm: init from krun as 0.2.0
Date: Thu, 17 Oct 2024 21:47:14 +0000
Message-ID: <347792.c2420660712@nixpkgs.nixlore.dev>
In-Reply-To: <347792@nixpkgs.nixlore.dev>
References: <347792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347792#issuecomment-2420660712
X-GitHub-Login: Liamolucko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It feels like it based on the debug log output and that my shell says this:
> 
> ```
> 
> [1]    302903 segmentation fault (core dumped)  ./result/bin/muvm sh
> 
> ```

I got the exact same error too: a proper version mismatch error would have made more sense, but I can attest that running muvm via. `environment.systemDependencies` rather than its original store path or disabling GPU support fixes it.

> But I'm not using `replaceRuntimeDependencies`.

I'm assuming you're using nixos-apple-silicon: to avoid rebuilding the world, by default when you enable GPU support, it uses `replaceRuntimeDependencies` to replace any references to nixpkgs' regular mesa with Asahi's patched mesa. My bad if you aren't using that / don't have GPU support enabled!

(I guess `replaceRuntimeDependencies` isn't really that relevant: the same thing would happen if you used an overlay, the point is just that nixos-apple-silicon doesn't use nixpkgs mesa and so anything that depends on mesa directly won't work outside your system configuration.)
