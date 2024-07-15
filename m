From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qpdf: split outputs; modernize
Date: Mon, 15 Jul 2024 05:24:25 +0000
Message-ID: <326390.c2227721591@nixpkgs.nixlore.dev>
In-Reply-To: <326390@nixpkgs.nixlore.dev>
References: <326390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326390#issuecomment-2227721591
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Splitting outputs sometimes causes breakages in dependent packages... I tested the build locally, (against `nixos-unstable`), and the contents in the different outputs seems almost perfect to me. I'll list it here just for reference:

```
$ tree $(nix build --print-out-paths --no-link -f. qpdf.{bin,dev,doc,lib,man,out}
/nix/store/3c9a59g8gcfpjsibp4lcx0r6rw7xkvq6-qpdf-11.9.1-bin
└── bin
    ├── fix-qdf
    ├── qpdf
    └── zlib-flate
/nix/store/vbyg26aw7xshfdhwn1h3c6v6j1hhzhyk-qpdf-11.9.1-dev
├── include
│   └── qpdf
│       ├── auto_job_c_att.hh
│       ├── auto_job_c_copy_att.hh
│       ├── auto_job_c_enc.hh
│       ├── auto_job_c_main.hh
│       ├── auto_job_c_pages.hh
│       ├── auto_job_c_set_page_labels.hh
│       ├── auto_job_c_uo.hh
│       ├── Buffer.hh
│       ├── BufferInputSource.hh
│       ├── ClosedFileInputSource.hh
│       ├── Constants.h
│       ├── DLL.h
│       ├── FileInputSource.hh
│       ├── InputSource.hh
│       ├── JSON.hh
│       ├── PDFVersion.hh
│       ├── Pipeline.hh
│       ├── Pl_Buffer.hh
│       ├── Pl_Concatenate.hh
│       ├── Pl_Count.hh
│       ├── Pl_DCT.hh
│       ├── Pl_Discard.hh
│       ├── Pl_Flate.hh
│       ├── Pl_Function.hh
│       ├── Pl_OStream.hh
│       ├── Pl_QPDFTokenizer.hh
│       ├── Pl_RunLength.hh
│       ├── Pl_StdioFile.hh
│       ├── Pl_String.hh
│       ├── PointerHolder.hh
│       ├── QIntC.hh
│       ├── QPDFAcroFormDocumentHelper.hh
│       ├── QPDFAnnotationObjectHelper.hh
│       ├── qpdf-c.h
│       ├── QPDFCryptoImpl.hh
│       ├── QPDFCryptoProvider.hh
│       ├── QPDFDocumentHelper.hh
│       ├── QPDFEFStreamObjectHelper.hh
│       ├── QPDFEmbeddedFileDocumentHelper.hh
│       ├── QPDFExc.hh
│       ├── QPDFFileSpecObjectHelper.hh
│       ├── QPDFFormFieldObjectHelper.hh
│       ├── QPDF.hh
│       ├── qpdfjob-c.h
│       ├── QPDFJob.hh
│       ├── qpdflogger-c.h
│       ├── QPDFLogger.hh
│       ├── QPDFMatrix.hh
│       ├── QPDFNameTreeObjectHelper.hh
│       ├── QPDFNumberTreeObjectHelper.hh
│       ├── QPDFObjectHandle.hh
│       ├── QPDFObjectHelper.hh
│       ├── QPDFObject.hh
│       ├── QPDFObjGen.hh
│       ├── QPDFOutlineDocumentHelper.hh
│       ├── QPDFOutlineObjectHelper.hh
│       ├── QPDFPageDocumentHelper.hh
│       ├── QPDFPageLabelDocumentHelper.hh
│       ├── QPDFPageObjectHelper.hh
│       ├── QPDFStreamFilter.hh
│       ├── QPDFSystemError.hh
│       ├── QPDFTokenizer.hh
│       ├── QPDFUsage.hh
│       ├── QPDFWriter.hh
│       ├── QPDFXRefEntry.hh
│       ├── QTC.hh
│       ├── QUtil.hh
│       ├── RandomDataProvider.hh
│       └── Types.h
├── lib
│   ├── cmake
│   │   └── qpdf
│   │       ├── libqpdfTargets.cmake
│   │       ├── libqpdfTargets-release.cmake
│   │       ├── qpdfConfig.cmake
│   │       └── qpdfConfigVersion.cmake
│   └── pkgconfig
│       └── libqpdf.pc
└── nix-support
    └── propagated-build-inputs
/nix/store/4zhsaqmd06s4fcgmpdjg7a23xhx15j2j-qpdf-11.9.1-doc
└── share
    └── doc
        └── qpdf
            ├── examples
            │   ├── extend-c-api.c
            │   ├── extend-c-api.h
            │   ├── extend-c-api-impl.cc
            │   ├── pdf-attach-file.cc
            │   ├── pdf-bookmarks.cc
            │   ├── pdf-c-objects.c
            │   ├── pdf-count-strings.cc
            │   ├── pdf-create.cc
            │   ├── pdf-custom-filter.cc
            │   ├── pdf-double-page-size.cc
            │   ├── pdf-filter-tokens.cc
            │   ├── pdf-invert-images.cc
            │   ├── pdf-linearize.c
            │   ├── pdf-mod-info.cc
            │   ├── pdf-name-number-tree.cc
            │   ├── pdf-npages.cc
            │   ├── pdf-overlay-page.cc
            │   ├── pdf-parse-content.cc
            │   ├── pdf-set-form-values.cc
            │   ├── pdf-split-pages.cc
            │   ├── qpdf-job.cc
            │   ├── qpdfjob-c.c
            │   ├── qpdfjob-c-save-attachment.c
            │   ├── qpdfjob-remove-annotations.cc
            │   └── qpdfjob-save-attachment.cc
            └── README-doc.txt
/nix/store/yzn4h9lfrscfkqjmzs6aw35g7qr2lw3g-qpdf-11.9.1-lib
└── lib
    ├── libqpdf.a
    ├── libqpdf.so -> libqpdf.so.29
    ├── libqpdf.so.29 -> libqpdf.so.29.9.1
    └── libqpdf.so.29.9.1
/nix/store/1h14r7rfxgr2ihgwani0zsq66zdsrqfn-qpdf-11.9.1-man
└── share
    └── man
        └── man1
            ├── fix-qdf.1.gz
            ├── qpdf.1.gz
            └── zlib-flate.1.gz
/nix/store/rcz5hfbl23hg02330dwff1isbw6haicf-qpdf-11.9.1

21 directories, 111 files
```

The only problem I found, was the contents of `${qpdf.dev}/lib/cmake/qpdf/libqpdfTargets.cmake`:

```cmake
# The installation prefix configured by this project.
set(_IMPORT_PREFIX "/nix/store/rcz5hfbl23hg02330dwff1isbw6haicf-qpdf-11.9.1")

# Create imported target qpdf::libqpdf
add_library(qpdf::libqpdf SHARED IMPORTED)

set_target_properties(qpdf::libqpdf PROPERTIES
  INTERFACE_INCLUDE_DIRECTORIES "${_IMPORT_PREFIX}/include"
)

# Create imported target qpdf::libqpdf_static
add_library(qpdf::libqpdf_static STATIC IMPORTED)

set_target_properties(qpdf::libqpdf_static PROPERTIES
  INTERFACE_INCLUDE_DIRECTORIES "${_IMPORT_PREFIX}/include"
  INTERFACE_LINK_LIBRARIES "/nix/store/rc18a8k50zmrif61250sfidkqvlg41ln-zlib-1.3.1/lib/libz.so;/nix/store/0dsiifpjc1cxbaa8d6b0kc6d2wijk7in-libjpeg-turbo-3.0.3/lib/libjpeg.so"
)
```

Note how the `out` output is an empty directory, and the `_IMPORT_PREFIX` is pointing to it... Perhaps the `.dev` output should be removed, and then the `out` output will include the cmake, pkgconfig files etc, and the cmake files will use the correct prefix.
