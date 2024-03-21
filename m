From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pretix, nixos/pretix: Not generating all languages
Date: Thu, 21 Mar 2024 13:33:55 +0000
Message-ID: <297708.c2012315545@nixpkgs.nixlore.dev>
In-Reply-To: <297708@nixpkgs.nixlore.dev>
References: <297708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297708#issuecomment-2012315545
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The locale is seen by `compilemessages`, but not by `compilejsi18n`, which originates in https://github.com/zyegfryed/django-statici18n. Happens to `pl-informal` as well.

```
# compilemessages
pretix> processing file django.po in /build/source/src/pretix/locale/uk/LC_MESSAGES
pretix> processing file djangojs.po in /build/source/src/pretix/locale/uk/LC_MESSAGES
pretix> processing file django.po in /build/source/src/pretix/locale/gl/LC_MESSAGES
pretix> processing file djangojs.po in /build/source/src/pretix/locale/gl/LC_MESSAGES
pretix> processing file django.po in /build/source/src/pretix/locale/ar/LC_MESSAGES
pretix> processing file djangojs.po in /build/source/src/pretix/locale/ar/LC_MESSAGES
pretix> processing file django.po in /build/source/src/pretix/locale/zh_Hant/LC_MESSAGES
pretix> processing file djangojs.po in /build/source/src/pretix/locale/zh_Hant/LC_MESSAGES
pretix> processing file django.po in /build/source/src/pretix/locale/ro/LC_MESSAGES
pretix> processing file djangojs.po in /build/source/src/pretix/locale/ro/LC_MESSAGES
pretix> processing file django.po in /build/source/src/pretix/locale/ja/LC_MESSAGES
pretix> processing file djangojs.po in /build/source/src/pretix/locale/ja/LC_MESSAGES
pretix> processing file djangojs.po in /build/source/src/pretix/locale/nan/LC_MESSAGES
pretix> processing file django.po in /build/source/src/pretix/locale/nan/LC_MESSAGES
pretix> processing file django.po in /build/source/src/pretix/locale/cy/LC_MESSAGES
pretix> processing file djangojs.po in /build/source/src/pretix/locale/cy/LC_MESSAGES
pretix> processing file django.po in /build/source/src/pretix/locale/pt/LC_MESSAGES
pretix> processing file djangojs.po in /build/source/src/pretix/locale/pt/LC_MESSAGES
pretix> processing file django.po in /build/source/src/pretix/locale/zh_Hans/LC_MESSAGES
pretix> processing file djangojs.po in /build/source/src/pretix/locale/zh_Hans/LC_MESSAGES
pretix> processing file django.po in /build/source/src/pretix/locale/da/LC_MESSAGES
pretix> processing file djangojs.po in /build/source/src/pretix/locale/da/LC_MESSAGES
pretix> processing file django.po in /build/source/src/pretix/locale/sl/LC_MESSAGES
pretix> processing file djangojs.po in /build/source/src/pretix/locale/sl/LC_MESSAGES
pretix> processing file django.po in /build/source/src/pretix/locale/el/LC_MESSAGES
pretix> processing file djangojs.po in /build/source/src/pretix/locale/el/LC_MESSAGES
pretix> processing file django.po in /build/source/src/pretix/locale/si/LC_MESSAGES
pretix> processing file djangojs.po in /build/source/src/pretix/locale/si/LC_MESSAGES
pretix> processing file django.po in /build/source/src/pretix/locale/cs/LC_MESSAGES
pretix> processing file djangojs.po in /build/source/src/pretix/locale/cs/LC_MESSAGES
pretix> processing file django.po in /build/source/src/pretix/locale/nb_NO/LC_MESSAGES
pretix> processing file djangojs.po in /build/source/src/pretix/locale/nb_NO/LC_MESSAGES
pretix> processing file djangojs.po in /build/source/src/pretix/locale/th/LC_MESSAGES
pretix> processing file django.po in /build/source/src/pretix/locale/th/LC_MESSAGES
pretix> processing file django.po in /build/source/src/pretix/locale/ko/LC_MESSAGES
pretix> processing file djangojs.po in /build/source/src/pretix/locale/ko/LC_MESSAGES
pretix> processing file django.po in /build/source/src/pretix/locale/ca/LC_MESSAGES
pretix> processing file djangojs.po in /build/source/src/pretix/locale/ca/LC_MESSAGES
pretix> processing file django.po in /build/source/src/pretix/locale/lt/LC_MESSAGES
pretix> processing file djangojs.po in /build/source/src/pretix/locale/lt/LC_MESSAGES
pretix> processing file django.po in /build/source/src/pretix/locale/fr/LC_MESSAGES
pretix> processing file djangojs.po in /build/source/src/pretix/locale/fr/LC_MESSAGES
pretix> processing file django.po in /build/source/src/pretix/locale/ang/LC_MESSAGES
pretix> processing file djangojs.po in /build/source/src/pretix/locale/ang/LC_MESSAGES
pretix> processing file django.po in /build/source/src/pretix/locale/id/LC_MESSAGES
pretix> processing file djangojs.po in /build/source/src/pretix/locale/id/LC_MESSAGES
pretix> processing file django.po in /build/source/src/pretix/locale/tr/LC_MESSAGES
pretix> processing file djangojs.po in /build/source/src/pretix/locale/tr/LC_MESSAGES
pretix> processing file djangojs.po in /build/source/src/pretix/locale/enm/LC_MESSAGES
pretix> processing file django.po in /build/source/src/pretix/locale/enm/LC_MESSAGES
pretix> processing file django.po in /build/source/src/pretix/locale/de_Informal/LC_MESSAGES
pretix> processing file djangojs.po in /build/source/src/pretix/locale/de_Informal/LC_MESSAGES
pretix> processing file django.po in /build/source/src/pretix/locale/sv/LC_MESSAGES
pretix> processing file djangojs.po in /build/source/src/pretix/locale/sv/LC_MESSAGES
pretix> processing file django.po in /build/source/src/pretix/locale/hr/LC_MESSAGES
pretix> processing file djangojs.po in /build/source/src/pretix/locale/hr/LC_MESSAGES
pretix> processing file django.po in /build/source/src/pretix/locale/pl/LC_MESSAGES
pretix> processing file djangojs.po in /build/source/src/pretix/locale/pl/LC_MESSAGES
pretix> processing file django.po in /build/source/src/pretix/locale/es/LC_MESSAGES
pretix> processing file djangojs.po in /build/source/src/pretix/locale/es/LC_MESSAGES
pretix> processing file django.po in /build/source/src/pretix/locale/hu/LC_MESSAGES
pretix> processing file djangojs.po in /build/source/src/pretix/locale/hu/LC_MESSAGES
pretix> processing file django.po in /build/source/src/pretix/locale/pt_PT/LC_MESSAGES
pretix> processing file djangojs.po in /build/source/src/pretix/locale/pt_PT/LC_MESSAGES
pretix> processing file django.po in /build/source/src/pretix/locale/nl/LC_MESSAGES
pretix> processing file djangojs.po in /build/source/src/pretix/locale/nl/LC_MESSAGES
pretix> processing file django.po in /build/source/src/pretix/locale/pl_Informal/LC_MESSAGES
pretix> processing file djangojs.po in /build/source/src/pretix/locale/pl_Informal/LC_MESSAGES
pretix> processing file django.po in /build/source/src/pretix/locale/it/LC_MESSAGES
pretix> processing file djangojs.po in /build/source/src/pretix/locale/it/LC_MESSAGES
pretix> processing file django.po in /build/source/src/pretix/locale/nl_Informal/LC_MESSAGES
pretix> processing file djangojs.po in /build/source/src/pretix/locale/nl_Informal/LC_MESSAGES
pretix> processing file django.po in /build/source/src/pretix/locale/de/LC_MESSAGES
pretix> processing file djangojs.po in /build/source/src/pretix/locale/de/LC_MESSAGES
pretix> processing file django.po in /build/source/src/pretix/locale/he/LC_MESSAGES
pretix> processing file djangojs.po in /build/source/src/pretix/locale/he/LC_MESSAGES
pretix> processing file django.po in /build/source/src/pretix/locale/ru/LC_MESSAGES
pretix> processing file djangojs.po in /build/source/src/pretix/locale/ru/LC_MESSAGES
pretix> processing file django.po in /build/source/src/pretix/locale/lv/LC_MESSAGES
pretix> processing file djangojs.po in /build/source/src/pretix/locale/lv/LC_MESSAGES
pretix> processing file djangojs.po in /build/source/src/pretix/locale/vi/LC_MESSAGES
pretix> processing file django.po in /build/source/src/pretix/locale/vi/LC_MESSAGES
pretix> processing file django.po in /build/source/src/pretix/locale/pt_BR/LC_MESSAGES
pretix> processing file djangojs.po in /build/source/src/pretix/locale/pt_BR/LC_MESSAGES
pretix> processing file django.po in /build/source/src/pretix/locale/fi/LC_MESSAGES
pretix> processing file djangojs.po in /build/source/src/pretix/locale/fi/LC_MESSAGES
pretix> processing file django.po in /build/source/src/pretix/helpers/locale/de_Informal/LC_MESSAGES
# compil;ejsi18n
pretix> processing language af
pretix> processing language ar
pretix> processing language ar-dz
pretix> processing language ast
pretix> processing language az
pretix> processing language bg
pretix> processing language be
pretix> processing language bn
pretix> processing language br
pretix> processing language bs
pretix> processing language ca
pretix> processing language ckb
pretix> processing language cs
pretix> processing language cy
pretix> processing language da
pretix> processing language de
pretix> processing language dsb
pretix> processing language el
pretix> processing language en
pretix> processing language en-au
pretix> processing language en-gb
pretix> processing language eo
pretix> processing language es
pretix> processing language es-ar
pretix> processing language es-co
pretix> processing language es-mx
pretix> processing language es-ni
pretix> processing language es-ve
pretix> processing language et
pretix> processing language eu
pretix> processing language fa
pretix> processing language fi
pretix> processing language fr
pretix> processing language fy
pretix> processing language ga
pretix> processing language gd
pretix> processing language gl
pretix> processing language he
pretix> processing language hi
pretix> processing language hr
pretix> processing language hsb
pretix> processing language hu
pretix> processing language hy
pretix> processing language ia
pretix> processing language id
pretix> processing language ig
pretix> processing language io
pretix> processing language is
pretix> processing language it
pretix> processing language ja
pretix> processing language ka
pretix> processing language kab
pretix> processing language kk
pretix> processing language km
pretix> processing language kn
pretix> processing language ko
pretix> processing language ky
pretix> processing language lb
pretix> processing language lt
pretix> processing language lv
pretix> processing language mk
pretix> processing language ml
pretix> processing language mn
pretix> processing language mr
pretix> processing language ms
pretix> processing language my
pretix> processing language nb
pretix> processing language ne
pretix> processing language nl
pretix> processing language nn
pretix> processing language os
pretix> processing language pa
pretix> processing language pl
pretix> processing language pt
pretix> processing language pt-br
pretix> processing language ro
pretix> processing language ru
pretix> processing language sk
pretix> processing language sl
pretix> processing language sq
pretix> processing language sr
pretix> processing language sr-latn
pretix> processing language sv
pretix> processing language sw
pretix> processing language ta
pretix> processing language te
pretix> processing language tg
pretix> processing language th
pretix> processing language tk
pretix> processing language tr
pretix> processing language tt
pretix> processing language udm
pretix> processing language uk
pretix> processing language ur
pretix> processing language uz
pretix> processing language vi
pretix> processing language zh-hans
pretix> processing language zh-hant
```
