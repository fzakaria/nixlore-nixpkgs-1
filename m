From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: onlyoffice-documentserver: cannot print or create PDF
Date: Tue, 25 Mar 2025 09:28:28 +0000
Message-ID: <385236.c2750630210@nixpkgs.nixlore.dev>
In-Reply-To: <385236@nixpkgs.nixlore.dev>
References: <385236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385236#issuecomment-2750630210
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/338794 doesn't fix this outright, but at least it gives a better trace:

```
#0  0x00007fe4643ed9a8 _ZN10CPdfWriter11GetFontPathERKNSt7__cxx1112basic_stringIwSt11char_traitsIwESaIwEEERKbS9_RS5_Rl (libPdfFile.so + 0x3a99a8)
#1  0x00007fe4643eddf5 _ZN10CPdfWriter10UpdateFontEv (libPdfFile.so + 0x3a9df5)
#2  0x00007fe4643ef1bd _ZN10CPdfWriter9EncodeGIDERKjPS0_S1_ (libPdfFile.so + 0x3ab1bd)
#3  0x00007fe4643f9238 _ZN10CPdfWriter20CommandDrawTextCHAR2EPjRKjS2_RKdS4_S4_S4_ (libPdfFile.so + 0x3b5238)
#4  0x00007fe46552493e _ZN22NSOnlineOfficeBinToPdf23ConvertBufferToRendererEPhlP20IMetafileToRenderter (libgraphics.so + 0x68e93e)
#5  0x00007fe4644117a3 _ZN22NSOnlineOfficeBinToPdfL18ConvertBufferToPdfEP8CPdfFilePhlP21CConvertFromBinParams.isra.0 (libPdfFile.so + 0x3cd7a3)
#6  0x00007fe464411b06 _ZN22NSOnlineOfficeBinToPdf15ConvertBinToPdfEP8CPdfFileRKNSt7__cxx1112basic_stringIwSt11char_traitsIwESaIwEEES9_bP21CConvertFromBinParams (libPdfFile.so + 0x3cdb06)
#7  0x00007fe4643e5a5c _ZN8CPdfFile25OnlineWordToPdfFromBinaryERKNSt7__cxx1112basic_stringIwSt11char_traitsIwESaIwEEES7_P21CConvertFromBinParams (libPdfFile.so + 0x3a1a5c)
#8  0x00000000007aaa4a n/a (/p4ybm9c0v90q6d67lw71d64s1am6xiwz-x2t-8.3.2/bin/x2t + 0x3aba4a)
#9  0x00000000531d0b70 n/a (n/a + 0x0)
ELF object binary architecture: AMD x86-64
```

So a way more helpful starting point for further debugging.
