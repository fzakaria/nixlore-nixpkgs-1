From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Don't depend on ffmpeg-full
Date: Mon, 04 Dec 2023 02:43:11 +0000
Message-ID: <271863.c1837750863@nixpkgs.nixlore.dev>
In-Reply-To: <271863@nixpkgs.nixlore.dev>
References: <271863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271863#issuecomment-1837750863
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

liquidsoap is a framework for interacting with media tools programmatically. It's very hard to know what features consumers use and so the package has (at least until now) aimed at being as feature complete as possible.

The closure of the package is 2.2G, switching to `ffmpeg` or `ffmpeg-headless` makes that 1.7G.

Looking at the ffmpeg package commit you've provided I've made a list of features gated behind full which I think are reasonable for liquidsoap users to care about:

* `withAom ? withFullDeps # AV1 reference encoder`
* `withFdkAac ? withFullDeps && withUnfree # Fraunhofer FDK AAC de/encoder`
* `withLibplacebo ? withFullDeps && !stdenv.isDarwin # libplacebo video processing library`
* `withWebp ? withFullDeps # WebP encoder`

Maybe:
* `withCelt ? withFullDeps # CELT decoder`
  * I've at least seen this mentioned while working with liquidsoap
  
I don't know much about HW transcoding, but I imagine it's important for us as well, whatever you land on in the discussion above.

I'd argue an AV1 encoder should be in the default ffmpeg package regardless of what liquidsoap needs.
  
Again it's hard to know what all users of liquidsoap use, but since nix makes it easy to override I think we can move forward to replace the dependency. Thanks for the initiative!
