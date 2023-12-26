From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-12-20
Date: Tue, 26 Dec 2023 13:43:39 +0000
Message-ID: <275620.c1869556335@nixpkgs.nixlore.dev>
In-Reply-To: <275620@nixpkgs.nixlore.dev>
References: <275620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275620#issuecomment-1869556335
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All postgresql versions are affected by libxml2 changes on aarch64-darwin. E.g. https://hydra.nixos.org/build/244436970

```
xml.c:1022:45: error: incompatible function pointer types passing 'void (void *, xmlErrorPtr)' (aka 'void (void *, struct _xmlError *)') to parameter of type 'xmlStructuredErrorFunc' (aka 'void (*)(void *, const struct _xmlError *)') [-Wincompatible-function-pointer-types]
        xmlSetStructuredErrorFunc((void *) errcxt, xml_errorHandler);
                                                   ^~~~~~~~~~~~~~~~
/nix/store/vpvhjfv5090jwdbzddw4p05i9p2j7ys2-libxml2-2.12.3-dev/include/libxml2/libxml/xmlerror.h:898:29: note: passing argument to parameter 'handler' here
                                 xmlStructuredErrorFunc handler);
                                                        ^
xml.c:1854:11: warning: cast from 'void (*)(StringInfo, const char *, ...)' (aka 'void (*)(struct StringInfoData *, const char *, ...)') to 'xmlGenericErrorFunc' (aka 'void (*)(void *, const char *, ...)') converts to incompatible function type [-Wcast-function-type-strict]
                                                           (xmlGenericErrorFunc) appendStringInfo);
                                                           ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
xml.c:3847:5: warning: cast from 'void (*)(xmlDocPtr)' (aka 'void (*)(struct _xmlDoc *)') to 'void (*)(xmlNodePtr)' (aka 'void (*)(struct _xmlNode *)') converts to incompatible function type [-Wcast-function-type-strict]
                                (void (*) (xmlNodePtr)) xmlFreeDoc : xmlFreeNode;
                                ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
xml.c:4541:55: error: incompatible function pointer types passing 'void (void *, xmlErrorPtr)' (aka 'void (void *, struct _xmlError *)') to parameter of type 'xmlStructuredErrorFunc' (aka 'void (*)(void *, const struct _xmlError *)') [-Wincompatible-function-pointer-types]
        xmlSetStructuredErrorFunc((void *) xtCxt->xmlerrcxt, xml_errorHandler);
                                                             ^~~~~~~~~~~~~~~~
/nix/store/vpvhjfv5090jwdbzddw4p05i9p2j7ys2-libxml2-2.12.3-dev/include/libxml2/libxml/xmlerror.h:898:29: note: passing argument to parameter 'handler' here
                                 xmlStructuredErrorFunc handler);
                                                        ^
xml.c:4595:55: error: incompatible function pointer types passing 'void (void *, xmlErrorPtr)' (aka 'void (void *, struct _xmlError *)') to parameter of type 'xmlStructuredErrorFunc' (aka 'void (*)(void *, const struct _xmlError *)') [-Wincompatible-function-pointer-types]
        xmlSetStructuredErrorFunc((void *) xtCxt->xmlerrcxt, xml_errorHandler);
                                                             ^~~~~~~~~~~~~~~~
/nix/store/vpvhjfv5090jwdbzddw4p05i9p2j7ys2-libxml2-2.12.3-dev/include/libxml2/libxml/xmlerror.h:898:29: note: passing argument to parameter 'handler' here
                                 xmlStructuredErrorFunc handler);
                                                        ^
xml.c:4738:55: error: incompatible function pointer types passing 'void (void *, xmlErrorPtr)' (aka 'void (void *, struct _xmlError *)') to parameter of type 'xmlStructuredErrorFunc' (aka 'void (*)(void *, const struct _xmlError *)') [-Wincompatible-function-pointer-types]
        xmlSetStructuredErrorFunc((void *) xtCxt->xmlerrcxt, xml_errorHandler);
                                                             ^~~~~~~~~~~~~~~~
/nix/store/vpvhjfv5090jwdbzddw4p05i9p2j7ys2-libxml2-2.12.3-dev/include/libxml2/libxml/xmlerror.h:898:29: note: passing argument to parameter 'handler' here
                                 xmlStructuredErrorFunc handler);
                                                        ^
2 warnings and 4 errors generated.
