From: "thillux" <thillux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] botan2: 2.19.3 -> 2.19.4
Date: Sun, 21 Apr 2024 12:40:38 +0000
Message-ID: <302530.c2068030007@nixpkgs.nixlore.dev>
In-Reply-To: <302530@nixpkgs.nixlore.dev>
References: <302530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302530#issuecomment-2068030007
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got access to a Macbook myself. The following error happens:

```
> $ bin/mtn manpage                                                                                                                                                               
*** Terminating app due to uncaught exception 'NSInvalidArgumentException', reason: '-[__NSCFString stringByStandardizingPath]: unrecognized selector sent to instance 0x600003328930'
*** First throw call stack:
(
	0   CoreFoundation                      0x000000019bf92ccc __exceptionPreprocess + 176
	1   libobjc.A.dylib                     0x000000019ba7a788 objc_exception_throw + 60
	2   CoreFoundation                      0x000000019c04502c -[NSObject(NSObject) __retain_OA] + 0
	3   CoreFoundation                      0x000000019befccdc ___forwarding___ + 1580
	4   CoreFoundation                      0x000000019befc5f0 _CF_forwarding_prep_0 + 96
	5   Foundation                          0x000000019cffbcd4 -[NSProcessInfo arguments] + 188
	6   CoreFoundation                      0x000000019c00eaac __getDefaultArguments_block_invoke + 96
	7   libdispatch.dylib                   0x000000019bc8e3e8 _dispatch_client_callout + 20
	8   libdispatch.dylib                   0x000000019bc8fc68 _dispatch_once_callout + 32
	9   CoreFoundation                      0x000000019c00e448 _addBackstopValuesForIdentifierAndSource + 652
	10  CoreFoundation                      0x000000019bec83dc __81-[_CFXPreferences(SourceAdditions) withNamedVolatileSourceForIdentifier:perform:]_block_invoke + 144
	11  CoreFoundation                      0x000000019c00e0e4 -[_CFXPreferences withNamedVolatileSourceForIdentifier:perform:] + 272
	12  CoreFoundation                      0x000000019bece764 -[CFPrefsSearchListSource addNamedVolatileSourceForIdentifier:] + 136
	13  CoreFoundation                      0x000000019c04d54c __108-[_CFXPreferences(SearchListAdditions) withSearchListForIdentifier:container:cloudConfigurationURL:perform:]_block_invoke.155 + 296
	14  CoreFoundation                      0x000000019c04d1f4 -[_CFXPreferences withSearchLists:] + 84
	15  CoreFoundation                      0x000000019bec9cb4 __108-[_CFXPreferences(SearchListAdditions) withSearchListForIdentifier:container:cloudConfigurationURL:perform:]_block_invoke + 300
	16  CoreFoundation                      0x000000019c04d3a0 -[_CFXPreferences withSearchListForIdentifier:container:cloudConfigurationURL:perform:] + 384
	17  CoreFoundation                      0x000000019bec95d8 -[_CFXPreferences copyAppValueForKey:identifier:container:configurationURL:] + 156
	18  CoreFoundation                      0x000000019bec9500 _CFPreferencesCopyAppValueWithContainerAndConfiguration + 112
	19  libintl.8.dylib                     0x0000000100a4424c _nl_locale_name_default + 72
	20  libintl.8.dylib                     0x0000000100a42480 libintl_dcigettext + 1984
	21  mtn                                 0x000000010011b100 _Z1FPKc + 24
	22  mtn                                 0x00000001001be2f4 _ZN8commands9cmd_storeC2Ev + 200
	23  mtn                                 0x00000001001bff48 _GLOBAL__sub_I_cmd_merging.cc + 1212
	24  dyld                                0x000000019bad105c ___ZZNK5dyld46Loader25findAndRunAllInitializersERNS_12RuntimeStateEENK3$_0clEv_block_invoke + 168
	25  dyld                                0x000000019bb0f0d4 ___ZNK5dyld313MachOAnalyzer18forEachInitializerER11DiagnosticsRKNS0_15VMAddrConverterEU13block_pointerFvjEPKv_block_invoke.202 + 172
	26  dyld                                0x000000019bb0299c ___ZNK5dyld39MachOFile14forEachSectionEU13block_pointerFvRKNS0_11SectionInfoEbRbE_block_invoke + 496
	27  dyld                                0x000000019bab22fc _ZNK5dyld39MachOFile18forEachLoadCommandER11DiagnosticsU13block_pointerFvPK12load_commandRbE + 300
	28  dyld                                0x000000019bb01930 _ZNK5dyld39MachOFile14forEachSectionEU13block_pointerFvRKNS0_11SectionInfoEbRbE + 192
	29  dyld                                0x000000019bb04208 _ZNK5dyld39MachOFile32forEachInitializerPointerSectionER11DiagnosticsU13block_pointerFvjjRbE + 160
	30  dyld                                0x000000019bb0edc8 _ZNK5dyld313MachOAnalyzer18forEachInitializerER11DiagnosticsRKNS0_15VMAddrConverterEU13block_pointerFvjEPKv + 432
	31  dyld                                0x000000019bacd070 _ZNK5dyld46Loader25findAndRunAllInitializersERNS_12RuntimeStateE + 524
	32  dyld                                0x000000019bad3614 _ZNK5dyld416JustInTimeLoader15runInitializersERNS_12RuntimeStateE + 36
	33  dyld                                0x000000019bacd45c _ZNK5dyld46Loader23runInitializersBottomUpERNS_12RuntimeStateERN5dyld35ArrayIPKS0_EE + 220
	34  dyld                                0x000000019bad10ec _ZZNK5dyld46Loader38runInitializersBottomUpPlusUpwardLinksERNS_12RuntimeStateEENK3$_1clEv + 116
	35  dyld                                0x000000019bacd628 _ZNK5dyld46Loader38runInitializersBottomUpPlusUpwardLinksERNS_12RuntimeStateE + 380
	36  dyld                                0x000000019baf04d8 _ZN5dyld44APIs25runAllInitializersForMainEv + 464
	37  dyld                                0x000000019bab6f7c _ZN5dyld4L7prepareERNS_4APIsEPKN5dyld313MachOAnalyzerE + 3156
	38  dyld                                0x000000019bab5edc start + 1844
)
libc++abi: terminating due to uncaught exception of type NSException
[1]    8998 abort      bin/mtn manpage
```
I disabled the manpage generation and tested the command used in the Makefile.
