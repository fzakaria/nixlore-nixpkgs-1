From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_libvirt-glib:_4.0.0_=E2=86=92_5.0.0?=
Date: Sun, 31 Dec 2023 14:34:02 +0000
Message-ID: <277930.c1872963425@nixpkgs.nixlore.dev>
In-Reply-To: <277930@nixpkgs.nixlore.dev>
References: <277930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277930#issuecomment-1872963425
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat looks like this also builds with `-Werror` (IIRC this is Vala thing):

```
../libvirt-gconfig/libvirt-gconfig-object.c: In function 'gvir_config_object_validate':
../libvirt-gconfig/libvirt-gconfig-object.c:200:37: error: passing argument 2 of 'xmlSetStructuredErrorFunc' from incompatible pointer type [-Werror=incompatible-pointer-types]
  200 |     xmlSetStructuredErrorFunc(NULL, gvir_xml_structured_error_nop);
      |                                     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |                                     |
      |                                     void (*)(void *, xmlError *) {aka void (*)(void *, struct _xmlError *)}
In file included from /nix/store/0ip1hyvhbyzk4xzbzqcbhzzw0kmf0xqb-libxml2-2.12.3-dev/include/libxml2/libxml/relaxng.h:14,
                 from ../libvirt-gconfig/libvirt-gconfig-object.c:28:
/nix/store/0ip1hyvhbyzk4xzbzqcbhzzw0kmf0xqb-libxml2-2.12.3-dev/include/libxml2/libxml/xmlerror.h:898:57: note: expected 'xmlStructuredErrorFunc' {aka 'void (*)(void *, const struct _xmlError *)'} but argument is of type 'void (*)(void *, xmlError *)' {aka 'void (*)(void *, struct _xmlError *)'}
  898 |                                  xmlStructuredErrorFunc handler);
      |                                  ~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~
```

This bump appears to fix that.
