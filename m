From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] isa-l: 2.31.0 -> 2.31.0-unstable-2024-04-25 to fix compilation on aarch64-darwin
Date: Wed, 23 Oct 2024 03:07:56 +0000
Message-ID: <350167.c2430750323@nixpkgs.nixlore.dev>
In-Reply-To: <350167@nixpkgs.nixlore.dev>
References: <350167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350167#issuecomment-2430750323
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for helping out!

> ### `aarch64-linux`
> ⏩ 1 package marked as broken and skipped:
> ❌ 12 packages failed to build:
> 
>     * home-assistant
> 
>     * home-assistant-component-tests.axis
> 
>     * home-assistant-component-tests.dremel_3d_printer
> 
>     * home-assistant-component-tests.fully_kiosk
> 
>     * home-assistant-component-tests.hassio
> 
>     * home-assistant-component-tests.sensor
> 
>     * home-assistant-component-tests.shelly
> 
>     * home-assistant-component-tests.sql
> 
>     * home-assistant-custom-components.mass
> 
>     * home-assistant.dist
> 
>     * python312Packages.homeassistant-stubs
> 
>     * python312Packages.homeassistant-stubs.dist

With nixbuild.net (`--eval-store auto --store ssh-ng://eu.nixbuild.net`), I built the following (changed) packages on aarch64-linux successfully:
* [home-assistant](https://nixbuild.net/builds/3371073?t=EtkBCm8KBWJ1aWxkCgpidWlsZDpyZWFkGAMiCQoHCAcSAxCLAyINCgsIBBIHOgUKAxiBCDImCiQKAggbEgYIBRICCAUaFgoECgIIBQoICgYg39SPxQYKBBoCCAAyFgoUCgIIGxIOCAISAxiACBIFEMHgzQESJAgAEiDstt5_VmqCytJJnZG9cv8NmA4e0hxToHdXTLAMfNa0zRpA1AfQ4-saMdQswdxxIbKfZVeD418Ky88-lyLqjGYoEtBTJe-QEpeFcrwQ9cDes992FfkBN94vEl899ubx8KznBSIiCiBIJjgLRfkEH1p_dE23Eiu14hcz033MN01qYB7Txs4ovw==)
* [python312Packages.homeassistant-stubs](https://nixbuild.net/builds/3371100?t=EtkBCm8KBWJ1aWxkCgpidWlsZDpyZWFkGAMiCQoHCAcSAxCLAyINCgsIBBIHOgUKAxiBCDImCiQKAggbEgYIBRICCAUaFgoECgIIBQoICgYgrdSPxQYKBBoCCAAyFgoUCgIIGxIOCAISAxiACBIFENzgzQESJAgAEiDgJkziUzsYRQFgldVfTzlhSRti-4ynCw7J691R2T-mGxpATAHsL6gkMaCKhEwgs0DbEUk_0F0qRnzu0v98vYIra6XrBfhQu9rVm-o2IjSCl93nHuO8uRbkg0zbYg0LEEoeBiIiCiCcd_6dxFkxfNeohl1UlGhi0boEsTGueExy0LsEFZiWWA==)
* [home-assistant-component-tests.fully_kiosk](https://nixbuild.net/builds/3371106?t=EtkBCm8KBWJ1aWxkCgpidWlsZDpyZWFkGAMiCQoHCAcSAxCLAyINCgsIBBIHOgUKAxiBCDImCiQKAggbEgYIBRICCAUaFgoECgIIBQoICgYgwdOPxQYKBBoCCAAyFgoUCgIIGxIOCAISAxiACBIFEOLgzQESJAgAEiB43LY29JpeXayOQ2GpOd6CEoPJJLDEaydbGw1f1tEnjhpAmHhs_iZJW5G69ZkKeP_miWOtk5-Kfw4YHgknalKukVlgWlcdt-Lyms0JUpcrNcTWJ0jYY2EM3oyNyoYhXNsQACIiCiDH0cyLce3IhMw7cNne3ZA0pKHCCLaQtxnyXzO6ch-zcQ==)
* [home-assistant-component-tests.sensor](https://nixbuild.net/builds/3371109?t=EtkBCm8KBWJ1aWxkCgpidWlsZDpyZWFkGAMiCQoHCAcSAxCLAyINCgsIBBIHOgUKAxiBCDImCiQKAggbEgYIBRICCAUaFgoECgIIBQoICgYg69KPxQYKBBoCCAAyFgoUCgIIGxIOCAISAxiACBIFEOXgzQESJAgAEiBtdGNLJKTab2kHslGrQDVTidSuTsSQEuroPEhFdHmfVBpAcgdbv3t6lJW0eZ4U2ce97uReiDYwG21Dqwf0a8fOHADNgNBE64m4gH_DQWnI6L-T9imXYmRPm8w0G6CcDfYEAyIiCiA1Q0LlvwdP_d3151lbcENKfxvH-a-CbrM-wmGE-uTtFA==)
* [home-assistant-component-tests.shelly](https://nixbuild.net/builds/3371110?t=EtkBCm8KBWJ1aWxkCgpidWlsZDpyZWFkGAMiCQoHCAcSAxCLAyINCgsIBBIHOgUKAxiBCDImCiQKAggbEgYIBRICCAUaFgoECgIIBQoICgYgltKPxQYKBBoCCAAyFgoUCgIIGxIOCAISAxiACBIFEObgzQESJAgAEiCdv4V4jdLsq2J1YOhbgKzGpIIXpQfzac-3Niv3l1hYYRpAlfzMTMMIzvsRRMSkPyAiU34-fi9LmuSFNgkksvcu2avPc66SN3DreVKJ1FyGJxq3-Zo3jC-gnrKA79LquRI7ByIiCiDxUUufenef8FkuEm2ZB62ztgcjahzy6yVla19vzl-zFg==)
* [home-assistant-custom-components.mass](https://nixbuild.net/builds/3371113?t=EtkBCm8KBWJ1aWxkCgpidWlsZDpyZWFkGAMiCQoHCAcSAxCLAyINCgsIBBIHOgUKAxiBCDImCiQKAggbEgYIBRICCAUaFgoECgIIBQoICgYgyMuPxQYKBBoCCAAyFgoUCgIIGxIOCAISAxiACBIFEOngzQESJAgAEiDHwEz_CE_KvwcmGZLNofVmrLwjBvypFBrx5h_fjzABGRpA0AKfNgUdlaI28WwZfxIbS-xGbT858z3MXEOwBhOjzIPx1ula6-0fE1iM3DbhnAkWRBN5WVoxfznlMay-K2CWACIiCiBK_NlTaB7fUl6S2dC_XNWiWjQC0NCq4UE-z3yoCWAaaA==)

The following packages failed to build on the master branch commit ce2cb6389f9d963248bdcac28c544ae54b5ffbc1 already:
* [home-assistant-component-tests.axis](https://nixbuild.net/builds/3371103?t=EtkBCm8KBWJ1aWxkCgpidWlsZDpyZWFkGAMiCQoHCAcSAxCLAyINCgsIBBIHOgUKAxiBCDImCiQKAggbEgYIBRICCAUaFgoECgIIBQoICgYgwtCPxQYKBBoCCAAyFgoUCgIIGxIOCAISAxiACBIFEN_gzQESJAgAEiDMkrfc1D7Ib3YXRrXIvgc3Lq2Ul9gS_Fs4N2z8ek5X3hpAe9UnnqHmCvKaRse_GOjL6qqJBX6_es7VSnGaUg8BBWiGp7OVo6AYP0JUbkasCicWDx9knCw2rdo4HzTDgIISDiIiCiBlnpblziG50XZf44DQe-zRwfIigzDGd7senCkjpMoKvg==)
* [home-assistant-component-tests.dremel_3d_printer](https://nixbuild.net/builds/3371105?t=EtkBCm8KBWJ1aWxkCgpidWlsZDpyZWFkGAMiCQoHCAcSAxCLAyINCgsIBBIHOgUKAxiBCDImCiQKAggbEgYIBRICCAUaFgoECgIIBQoICgYgidCPxQYKBBoCCAAyFgoUCgIIGxIOCAISAxiACBIFEOHgzQESJAgAEiAJGgNpNHhFz0OFjycHKxEWaqPzQqyBN_pL_fNy3dXrshpAJSjStn9MqB2Iz_dAF5eI94nWh4QcSki3ADPb1jHGFMee-kQEiSCpgRAFZV9Ntufs6D0kbu-iovdlifvFMNZuCyIiCiB1sOz6T3FIGNUOHCD5iMf39-aj7Z-2N02qGTlWUjehqg==)
* [home-assistant-component-tests.hassio](https://nixbuild.net/builds/3371107?t=EtkBCm8KBWJ1aWxkCgpidWlsZDpyZWFkGAMiCQoHCAcSAxCLAyINCgsIBBIHOgUKAxiBCDImCiQKAggbEgYIBRICCAUaFgoECgIIBQoICgYgts2PxQYKBBoCCAAyFgoUCgIIGxIOCAISAxiACBIFEOPgzQESJAgAEiCd9xaMY1x1IlsIUhtBiFQVTgNXPFRdlxHiixVgTmsywxpAjyeD_Fc_ZRCWopwMI13tT_HKEf20yO85myN0ZIhzD_8EMsZk_77t_p7s2WVNvaD9ogFqmA-JTq1KAzcvlgl-AyIiCiBBZuPMEoOlhBDkUH7pQcfNHjW5IbjvBkGY0Wif1Il1Yg==)
* [home-assistant-component-tests.sql](https://nixbuild.net/builds/3371111?t=EtkBCm8KBWJ1aWxkCgpidWlsZDpyZWFkGAMiCQoHCAcSAxCLAyINCgsIBBIHOgUKAxiBCDImCiQKAggbEgYIBRICCAUaFgoECgIIBQoICgYgkcqPxQYKBBoCCAAyFgoUCgIIGxIOCAISAxiACBIFEOfgzQESJAgAEiCa-Penf0ueJWvxAgy14HDdzZLOjMBP9CxAWVbVPkrQwxpA3D5fl3I8VXFEKeYw-eauYfF9m20OOMB-Ej7ESFfjJ_upH6uQP3SQne5lnDA7weKrlS6AgerisY_eDx2H5B5wBiIiCiBOV3PuR04MynV37K_4_pcVt5_iwegtLarcdYG035CNHg==)

To sum up, this change of the isa-l package doesn't break packages on aarch64-linux.
