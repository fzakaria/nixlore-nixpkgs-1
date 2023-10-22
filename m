From: "pks-t" <pks-t@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodi.packages.sendtokodi: init at 0.9.557
Date: Sun, 22 Oct 2023 15:10:13 +0000
Message-ID: <262704.c1774119656@nixpkgs.nixlore.dev>
In-Reply-To: <262704@nixpkgs.nixlore.dev>
References: <262704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262704#issuecomment-1774119656
X-GitHub-Login: pks-t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sun, Oct 22, 2023 at 08:07:10AM -0700, Martin Weinelt wrote:
> @mweinelt commented on this pull request.
> 
> 
> 
> > +{ lib, buildKodiAddon, fetchFromGitHub, addonUpdateScript, inputstreamhelper }:
> +
> +buildKodiAddon rec {
> +  pname = "sendtokodi";
> +  namespace = "plugin.video.sendtokodi";
> +  version = "0.9.557";
> +
> +  src = fetchFromGitHub {
> +    owner = "firsttris";
> +    repo = "plugin.video.sendtokodi";
> +    rev = "v${version}";
> +    hash = "sha256-Ga+9Q7x8+sEmQmteHbSyCahZ/T/l28BAEM84w7bf7z8=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    inputstreamhelper
> 
> ```suggestion
>     inputstreamhelper
>     yt-dlp
>     youtuber-dl
> ```
> 
> And patch away the lib prefix here: https://github.com/firsttris/plugin.video.sendtokodi/blob/master/service.py#L242-L246
> 
> That should possibly allow us to purge them from the lib directory.

Yeah, that should likely work alright and isn't all that involved. I'll
have a go at this later today and test the result.
