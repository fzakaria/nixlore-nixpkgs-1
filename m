From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/hardware/ipu6: update all related packages
Date: Wed, 06 Dec 2023 18:07:24 +0000
Message-ID: <268618.c1843411917@nixpkgs.nixlore.dev>
In-Reply-To: <268618@nixpkgs.nixlore.dev>
References: <268618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268618#issuecomment-1843411917
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Been doing some more testing. I think part of the issue is this:

```
❯ ldd /nix/store/2xmpl42m1hhpqjkfqdarpgr0fb2vs99c-ipu6ep-camera-hal-unstable-2023-09-25/lib/libcamhal.so
...
	libia_cca.so => not found
	libia_aiq.so => not found
	libia_aiqb_parser.so => not found
	libia_cmc_parser.so => not found
	libia_exc.so => not found
	libia_mkn.so => not found
	libia_emd_decoder.so => not found
	libia_bcomp.so => not found
	libia_nvm.so => not found
	libia_log.so => not found
	libia_dvs.so => not found
	libia_coordinate.so => not found
	libia_ltm.so => not found
	libia_lard.so => not found
	libia_isp_bxt.so => not found
	libbroxton_ia_pal.so => not found
	libgcss.so.0 => not found
...
```
All of these libraries should come from `ipu6-camera-bins` and for some reason they're not being found while building icamerasrc (likely related with them being in a folder for the ipu target now).
