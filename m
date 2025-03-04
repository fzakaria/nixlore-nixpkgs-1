From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Firefox: 135.0.1 -> 136.0; 128.7.0esr -> 128.8.0esr
Date: Tue, 04 Mar 2025 04:17:16 +0000
Message-ID: <386854.c2696148629@nixpkgs.nixlore.dev>
In-Reply-To: <386854@nixpkgs.nixlore.dev>
References: <386854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386854#issuecomment-2696148629
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rapid fails to link against icu76.
```
ld.lld: error: undefined symbol: u_charType_76
>>> referenced by UnicodeProperties.h:39 (/build/firefox-136.0/objdir/dist/include/mozilla/intl/UnicodeProperties.h:39)
>>>               ../../../uriloader/exthandler/Unified_cpp_uriloader_exthandler0.o:(nsExternalHelperAppService::SanitizeFileName(nsTSubstring<char16_t>&, unsigned int))
>>> referenced by UnicodeProperties.h:39 (/build/firefox-136.0/objdir/dist/include/mozilla/intl/UnicodeProperties.h:39)
>>>               ../../../uriloader/exthandler/Unified_cpp_uriloader_exthandler0.o:(nsExternalHelperAppService::SanitizeFileName(nsTSubstring<char16_t>&, unsigned int))
>>> referenced by UnicodeProperties.h:39 (/build/firefox-136.0/objdir/dist/include/mozilla/intl/UnicodeProperties.h:39)
>>>               ../../components/find/Unified_cpp_components_find0.o:(nsFind::Find(nsTSubstring<char16_t> const&, nsRange*, nsRange*, nsRange*, nsRange**))
>>> referenced 57 more times

ld.lld: error: undefined symbol: icu_76::UnicodeSet::UnicodeSet()
>>> referenced by special-case.cc:21 (/build/firefox-136.0/js/src/irregexp/imported/special-case.cc:21)
>>>               Unified_cpp_js_src_irregexp2.o:(v8::internal::BuildIgnoreSet()) in archive ../../../js/src/build/libjs_static.a
>>> referenced by special-case.cc:57 (/build/firefox-136.0/js/src/irregexp/imported/special-case.cc:57)
>>>               Unified_cpp_js_src_irregexp2.o:(v8::internal::BuildSpecialAddSet()) in archive ../../../js/src/build/libjs_static.a
>>> referenced by regexp-compiler-tonode.cc:435 (/build/firefox-136.0/js/src/irregexp/imported/regexp-compiler-tonode.cc:435)
>>>               Unified_cpp_js_src_irregexp1.o:(v8::internal::CharacterRange::AddUnicodeCaseEquivalents(v8::internal::ZoneList<v8::internal::CharacterRange>*, v8::internal::Zone*)) in archive ../../../js/src/build/libjs_static.a
>>> referenced 3 more times

ld.lld: error: undefined symbol: icu_76::UnicodeSet::add(int)
>>> referenced by special-case.cc:22 (/build/firefox-136.0/js/src/irregexp/imported/special-case.cc:22)
>>>               Unified_cpp_js_src_irregexp2.o:(v8::internal::BuildIgnoreSet()) in archive ../../../js/src/build/libjs_static.a
>>> referenced by special-case.cc:23 (/build/firefox-136.0/js/src/irregexp/imported/special-case.cc:23)
>>>               Unified_cpp_js_src_irregexp2.o:(v8::internal::BuildIgnoreSet()) in archive ../../../js/src/build/libjs_static.a
>>> referenced by special-case.cc:24 (/build/firefox-136.0/js/src/irregexp/imported/special-case.cc:24)
>>>               Unified_cpp_js_src_irregexp2.o:(v8::internal::BuildIgnoreSet()) in archive ../../../js/src/build/libjs_static.a
>>> referenced 24 more times

ld.lld: error: undefined symbol: icu_76::UnicodeSet::add(int, int)
>>> referenced by special-case.cc:28 (/build/firefox-136.0/js/src/irregexp/imported/special-case.cc:28)
>>>               Unified_cpp_js_src_irregexp2.o:(v8::internal::BuildIgnoreSet()) in archive ../../../js/src/build/libjs_static.a
>>> referenced by special-case.cc:38 (/build/firefox-136.0/js/src/irregexp/imported/special-case.cc:38)
>>>               Unified_cpp_js_src_irregexp2.o:(v8::internal::BuildIgnoreSet()) in archive ../../../js/src/build/libjs_static.a
>>> referenced by special-case.cc:39 (/build/firefox-136.0/js/src/irregexp/imported/special-case.cc:39)
>>>               Unified_cpp_js_src_irregexp2.o:(v8::internal::BuildIgnoreSet()) in archive ../../../js/src/build/libjs_static.a
>>> referenced 3 more times

ld.lld: error: undefined symbol: icu_76::UnicodeSet::freeze()
>>> referenced by special-case.cc:40 (/build/firefox-136.0/js/src/irregexp/imported/special-case.cc:40)
>>>               Unified_cpp_js_src_irregexp2.o:(v8::internal::BuildIgnoreSet()) in archive ../../../js/src/build/libjs_static.a
>>> referenced by special-case.cc:69 (/build/firefox-136.0/js/src/irregexp/imported/special-case.cc:69)
>>>               Unified_cpp_js_src_irregexp2.o:(v8::internal::BuildSpecialAddSet()) in archive ../../../js/src/build/libjs_static.a

ld.lld: error: undefined symbol: icu_76::UnicodeSet::~UnicodeSet()
>>> referenced by special-case.cc:44 (/build/firefox-136.0/js/src/irregexp/imported/special-case.cc:44)
>>>               Unified_cpp_js_src_irregexp2.o:(v8::base::LazyInstanceImpl<v8::internal::IgnoreSetData>::~LazyInstanceImpl()) in archive ../../../js/src/build/libjs_static.a
>>> referenced by special-case.cc:73 (/build/firefox-136.0/js/src/irregexp/imported/special-case.cc:73)
>>>               Unified_cpp_js_src_irregexp2.o:(v8::base::LazyInstanceImpl<v8::internal::SpecialAddSetData>::~LazyInstanceImpl()) in archive ../../../js/src/build/libjs_static.a
>>> referenced by regexp-compiler-tonode.cc:448 (/build/firefox-136.0/js/src/irregexp/imported/regexp-compiler-tonode.cc:448)
>>>               Unified_cpp_js_src_irregexp1.o:(v8::internal::CharacterRange::AddUnicodeCaseEquivalents(v8::internal::ZoneList<v8::internal::CharacterRange>*, v8::internal::Zone*)) in archive ../../../js/src/build/libjs_static.a
>>> referenced 5 more times

ld.lld: error: undefined symbol: u_isalpha_76
>>> referenced by UnicodeShim.cpp:193 (/build/firefox-136.0/js/src/irregexp/util/UnicodeShim.cpp:193)
>>>               Unified_cpp_js_src_irregexp2.o:(v8::unibrow::Letter::Is(unsigned int)) in archive ../../../js/src/build/libjs_static.a

ld.lld: error: undefined symbol: icu_76::UnicodeSet::closeOver(int)
>>> referenced by regexp-compiler-tonode.cc:441 (/build/firefox-136.0/js/src/irregexp/imported/regexp-compiler-tonode.cc:441)
>>>               Unified_cpp_js_src_irregexp1.o:(v8::internal::CharacterRange::AddUnicodeCaseEquivalents(v8::internal::ZoneList<v8::internal::CharacterRange>*, v8::internal::Zone*)) in archive ../../../js/src/build/libjs_static.a
>>> referenced by regexp-compiler-tonode.cc:1485 (/build/firefox-136.0/js/src/irregexp/imported/regexp-compiler-tonode.cc:1485)
>>>               Unified_cpp_js_src_irregexp1.o:(v8::internal::CharacterRange::AddCaseEquivalents(v8::internal::Isolate*, v8::internal::Zone*, v8::internal::ZoneList<v8::internal::CharacterRange>*, bool)) in archive ../../../js/src/build/libjs_static.a
>>> referenced by regexp-parser.cc:240 (/build/firefox-136.0/js/src/irregexp/imported/regexp-parser.cc:240)
>>>               Unified_cpp_js_src_irregexp1.o:(v8::internal::(anonymous namespace)::RegExpTextBuilder::AddTrailSurrogate(char16_t)) in archive ../../../js/src/build/libjs_static.a
>>> referenced 2 more times

ld.lld: error: undefined symbol: icu_76::UnicodeSet::getRangeCount() const
>>> referenced by regexp-compiler-tonode.cc:442 (/build/firefox-136.0/js/src/irregexp/imported/regexp-compiler-tonode.cc:442)
>>>               Unified_cpp_js_src_irregexp1.o:(v8::internal::CharacterRange::AddUnicodeCaseEquivalents(v8::internal::ZoneList<v8::internal::CharacterRange>*, v8::internal::Zone*)) in archive ../../../js/src/build/libjs_static.a
>>> referenced by regexp-compiler-tonode.cc:442 (/build/firefox-136.0/js/src/irregexp/imported/regexp-compiler-tonode.cc:442)
>>>               Unified_cpp_js_src_irregexp1.o:(v8::internal::CharacterRange::AddUnicodeCaseEquivalents(v8::internal::ZoneList<v8::internal::CharacterRange>*, v8::internal::Zone*)) in archive ../../../js/src/build/libjs_static.a
>>> referenced by regexp-compiler-tonode.cc:1490 (/build/firefox-136.0/js/src/irregexp/imported/regexp-compiler-tonode.cc:1490)
>>>               Unified_cpp_js_src_irregexp1.o:(v8::internal::CharacterRange::AddCaseEquivalents(v8::internal::Isolate*, v8::internal::Zone*, v8::internal::ZoneList<v8::internal::CharacterRange>*, bool)) in archive ../../../js/src/build/libjs_static.a
>>> referenced 5 more times

ld.lld: error: undefined symbol: icu_76::UnicodeSet::getRangeStart(int) const
>>> referenced by regexp-compiler-tonode.cc:443 (/build/firefox-136.0/js/src/irregexp/imported/regexp-compiler-tonode.cc:443)
>>>               Unified_cpp_js_src_irregexp1.o:(v8::internal::CharacterRange::AddUnicodeCaseEquivalents(v8::internal::ZoneList<v8::internal::CharacterRange>*, v8::internal::Zone*)) in archive ../../../js/src/build/libjs_static.a
>>> referenced by regexp-compiler-tonode.cc:1491 (/build/firefox-136.0/js/src/irregexp/imported/regexp-compiler-tonode.cc:1491)
>>>               Unified_cpp_js_src_irregexp1.o:(v8::internal::CharacterRange::AddCaseEquivalents(v8::internal::Isolate*, v8::internal::Zone*, v8::internal::ZoneList<v8::internal::CharacterRange>*, bool)) in archive ../../../js/src/build/libjs_static.a
>>> referenced by regexp-parser.cc:2027 (/build/firefox-136.0/js/src/irregexp/imported/regexp-parser.cc:2027)
>>>               Unified_cpp_js_src_irregexp1.o:(v8::internal::(anonymous namespace)::(anonymous namespace)::LookupPropertyValueName(UProperty, char const*, bool, v8::internal::ZoneList<v8::internal::CharacterRange>*, v8::internal::ZoneMap<v8::base::Vector<unsigned int const>, v8::internal::RegExpTree*, v8::internal::CharacterClassStringLess>*, JS::RegExpFlags, v8::internal::Zone*)) in archive ../../../js/src/build/libjs_static.a
>>> referenced 4 more times

ld.lld: error: undefined symbol: icu_76::UnicodeSet::getRangeEnd(int) const
>>> referenced by regexp-compiler-tonode.cc:443 (/build/firefox-136.0/js/src/irregexp/imported/regexp-compiler-tonode.cc:443)
>>>               Unified_cpp_js_src_irregexp1.o:(v8::internal::CharacterRange::AddUnicodeCaseEquivalents(v8::internal::ZoneList<v8::internal::CharacterRange>*, v8::internal::Zone*)) in archive ../../../js/src/build/libjs_static.a
>>> referenced by regexp-compiler-tonode.cc:1492 (/build/firefox-136.0/js/src/irregexp/imported/regexp-compiler-tonode.cc:1492)
>>>               Unified_cpp_js_src_irregexp1.o:(v8::internal::CharacterRange::AddCaseEquivalents(v8::internal::Isolate*, v8::internal::Zone*, v8::internal::ZoneList<v8::internal::CharacterRange>*, bool)) in archive ../../../js/src/build/libjs_static.a
>>> referenced by regexp-parser.cc:2027 (/build/firefox-136.0/js/src/irregexp/imported/regexp-parser.cc:2027)
>>>               Unified_cpp_js_src_irregexp1.o:(v8::internal::(anonymous namespace)::(anonymous namespace)::LookupPropertyValueName(UProperty, char const*, bool, v8::internal::ZoneList<v8::internal::CharacterRange>*, v8::internal::ZoneMap<v8::base::Vector<unsigned int const>, v8::internal::RegExpTree*, v8::internal::CharacterClassStringLess>*, JS::RegExpFlags, v8::internal::Zone*)) in archive ../../../js/src/build/libjs_static.a
>>> referenced 4 more times

ld.lld: error: undefined symbol: icu_76::UnicodeString::UnicodeString(char16_t)
>>> referenced by regexp-compiler-tonode.cc:696 (/build/firefox-136.0/js/src/irregexp/imported/regexp-compiler-tonode.cc:696)
>>>               Unified_cpp_js_src_irregexp1.o:(v8::internal::(anonymous namespace)::CompareFirstCharCaseInsensitive(v8::internal::RegExpTree* const*, v8::internal::RegExpTree* const*)) in archive ../../../js/src/build/libjs_static.a
>>> referenced by regexp-compiler-tonode.cc:697 (/build/firefox-136.0/js/src/irregexp/imported/regexp-compiler-tonode.cc:697)
>>>               Unified_cpp_js_src_irregexp1.o:(v8::internal::(anonymous namespace)::CompareFirstCharCaseInsensitive(v8::internal::RegExpTree* const*, v8::internal::RegExpTree* const*)) in archive ../../../js/src/build/libjs_static.a
>>> referenced by regexp-compiler-tonode.cc:836 (/build/firefox-136.0/js/src/irregexp/imported/regexp-compiler-tonode.cc:836)
>>>               Unified_cpp_js_src_irregexp1.o:(v8::internal::RegExpDisjunction::RationalizeConsecutiveAtoms(v8::internal::RegExpCompiler*)) in archive ../../../js/src/build/libjs_static.a
>>> referenced 3 more times

ld.lld: error: undefined symbol: icu_76::UnicodeString::~UnicodeString()
>>> referenced by regexp-compiler-tonode.cc:696 (/build/firefox-136.0/js/src/irregexp/imported/regexp-compiler-tonode.cc:696)
>>>               Unified_cpp_js_src_irregexp1.o:(v8::internal::(anonymous namespace)::CompareFirstCharCaseInsensitive(v8::internal::RegExpTree* const*, v8::internal::RegExpTree* const*)) in archive ../../../js/src/build/libjs_static.a
>>> referenced by regexp-compiler-tonode.cc:696 (/build/firefox-136.0/js/src/irregexp/imported/regexp-compiler-tonode.cc:696)
>>>               Unified_cpp_js_src_irregexp1.o:(v8::internal::(anonymous namespace)::CompareFirstCharCaseInsensitive(v8::internal::RegExpTree* const*, v8::internal::RegExpTree* const*)) in archive ../../../js/src/build/libjs_static.a
>>> referenced by regexp-compiler-tonode.cc:861 (/build/firefox-136.0/js/src/irregexp/imported/regexp-compiler-tonode.cc:861)
>>>               Unified_cpp_js_src_irregexp1.o:(v8::internal::RegExpDisjunction::RationalizeConsecutiveAtoms(v8::internal::RegExpCompiler*)) in archive ../../../js/src/build/libjs_static.a
>>> referenced 8 more times

ld.lld: error: undefined symbol: icu_76::UnicodeString::doEquals(char16_t const*, int) const
>>> referenced by unistr.h:3774 (/nix/store/rdlkzdr5q8x8qbzpipbs6n04alr7kgyi-icu4c-76.1-dev/include/unicode/unistr.h:3774)
>>>               Unified_cpp_js_src_irregexp1.o:(v8::internal::RegExpDisjunction::RationalizeConsecutiveAtoms(v8::internal::RegExpCompiler*)) in archive ../../../js/src/build/libjs_static.a
>>> referenced by unistr.h:3774 (/nix/store/rdlkzdr5q8x8qbzpipbs6n04alr7kgyi-icu4c-76.1-dev/include/unicode/unistr.h:3774)
>>>               Unified_cpp_js_src_irregexp1.o:(v8::internal::RegExpDisjunction::RationalizeConsecutiveAtoms(v8::internal::RegExpCompiler*)) in archive ../../../js/src/build/libjs_static.a

ld.lld: error: undefined symbol: icu_76::UnicodeString::doCaseCompare(int, int, char16_t const*, int, int, unsigned int) const
>>> referenced by unistr.h:4438 (/nix/store/rdlkzdr5q8x8qbzpipbs6n04alr7kgyi-icu4c-76.1-dev/include/unicode/unistr.h:4438)
>>>               Unified_cpp_js_src_irregexp1.o:(v8::internal::RegExpDisjunction::RationalizeConsecutiveAtoms(v8::internal::RegExpCompiler*)) in archive ../../../js/src/build/libjs_static.a
>>> referenced by unistr.h:4459 (/nix/store/rdlkzdr5q8x8qbzpipbs6n04alr7kgyi-icu4c-76.1-dev/include/unicode/unistr.h:4459)
>>>               Unified_cpp_js_src_irregexp1.o:(v8::internal::IrregexpInterpreter::Result v8::internal::(anonymous namespace)::RawMatch<char16_t>(v8::internal::Isolate*, v8::internal::Tagged<v8::internal::TrustedByteArray>*, v8::internal::Tagged<v8::internal::String>*, v8::base::Vector<char16_t const>, int*, int, int, int, unsigned int, v8::internal::RegExp::CallOrigin, unsigned int)) in archive ../../../js/src/build/libjs_static.a
>>> referenced by unistr.h:4459 (/nix/store/rdlkzdr5q8x8qbzpipbs6n04alr7kgyi-icu4c-76.1-dev/include/unicode/unistr.h:4459)
>>>               Unified_cpp_js_src_irregexp1.o:(v8::internal::IrregexpInterpreter::Result v8::internal::(anonymous namespace)::RawMatch<char16_t>(v8::internal::Isolate*, v8::internal::Tagged<v8::internal::TrustedByteArray>*, v8::internal::Tagged<v8::internal::String>*, v8::base::Vector<char16_t const>, int*, int, int, int, unsigned int, v8::internal::RegExp::CallOrigin, unsigned int)) in archive ../../../js/src/build/libjs_static.a
>>> referenced 2 more times

ld.lld: error: undefined symbol: icu_76::UnicodeSet::UnicodeSet(icu_76::UnicodeSet const&)
>>> referenced by regexp-compiler-tonode.cc:1483 (/build/firefox-136.0/js/src/irregexp/imported/regexp-compiler-tonode.cc:1483)
>>>               Unified_cpp_js_src_irregexp1.o:(v8::internal::CharacterRange::AddCaseEquivalents(v8::internal::Isolate*, v8::internal::Zone*, v8::internal::ZoneList<v8::internal::CharacterRange>*, bool)) in archive ../../../js/src/build/libjs_static.a

ld.lld: error: undefined symbol: icu_76::UnicodeSet::removeAll(icu_76::UnicodeSet const&)
>>> referenced by regexp-compiler-tonode.cc:1484 (/build/firefox-136.0/js/src/irregexp/imported/regexp-compiler-tonode.cc:1484)
>>>               Unified_cpp_js_src_irregexp1.o:(v8::internal::CharacterRange::AddCaseEquivalents(v8::internal::Isolate*, v8::internal::Zone*, v8::internal::ZoneList<v8::internal::CharacterRange>*, bool)) in archive ../../../js/src/build/libjs_static.a
>>> referenced by regexp-compiler-tonode.cc:1486 (/build/firefox-136.0/js/src/irregexp/imported/regexp-compiler-tonode.cc:1486)
>>>               Unified_cpp_js_src_irregexp1.o:(v8::internal::CharacterRange::AddCaseEquivalents(v8::internal::Isolate*, v8::internal::Zone*, v8::internal::ZoneList<v8::internal::CharacterRange>*, bool)) in archive ../../../js/src/build/libjs_static.a
>>> referenced by regexp-compiler-tonode.cc:1487 (/build/firefox-136.0/js/src/irregexp/imported/regexp-compiler-tonode.cc:1487)
>>>               Unified_cpp_js_src_irregexp1.o:(v8::internal::CharacterRange::AddCaseEquivalents(v8::internal::Isolate*, v8::internal::Zone*, v8::internal::ZoneList<v8::internal::CharacterRange>*, bool)) in archive ../../../js/src/build/libjs_static.a

ld.lld: error: undefined symbol: icu_76::UnicodeString::UnicodeString(char16_t const*, int)
>>> referenced by regexp-macro-assembler.cc:71 (/build/firefox-136.0/js/src/irregexp/imported/regexp-macro-assembler.cc:71)
>>>               Unified_cpp_js_src_irregexp1.o:(v8::internal::IrregexpInterpreter::Result v8::internal::(anonymous namespace)::RawMatch<char16_t>(v8::internal::Isolate*, v8::internal::Tagged<v8::internal::TrustedByteArray>*, v8::internal::Tagged<v8::internal::String>*, v8::base::Vector<char16_t const>, int*, int, int, int, unsigned int, v8::internal::RegExp::CallOrigin, unsigned int)) in archive ../../../js/src/build/libjs_static.a
>>> referenced by regexp-macro-assembler.cc:71 (/build/firefox-136.0/js/src/irregexp/imported/regexp-macro-assembler.cc:71)
>>>               Unified_cpp_js_src_irregexp1.o:(v8::internal::IrregexpInterpreter::Result v8::internal::(anonymous namespace)::RawMatch<char16_t>(v8::internal::Isolate*, v8::internal::Tagged<v8::internal::TrustedByteArray>*, v8::internal::Tagged<v8::internal::String>*, v8::base::Vector<char16_t const>, int*, int, int, int, unsigned int, v8::internal::RegExp::CallOrigin, unsigned int)) in archive ../../../js/src/build/libjs_static.a
>>> referenced by regexp-macro-assembler.cc:71 (/build/firefox-136.0/js/src/irregexp/imported/regexp-macro-assembler.cc:71)
>>>               Unified_cpp_js_src_irregexp1.o:(v8::internal::RegExpMacroAssembler::CaseInsensitiveCompareUnicode(unsigned long, unsigned long, unsigned long, v8::internal::Isolate*)) in archive ../../../js/src/build/libjs_static.a

ld.lld: error: undefined symbol: u_getPropertyEnum_76
>>> referenced by regexp-parser.cc:2249 (/build/firefox-136.0/js/src/irregexp/imported/regexp-parser.cc:2249)
>>>               Unified_cpp_js_src_irregexp1.o:(v8::internal::(anonymous namespace)::RegExpParserImpl<unsigned char>::TryParseCharacterClassEscape(unsigned int, v8::internal::(anonymous namespace)::InClassEscapeState, v8::internal::ZoneList<v8::internal::CharacterRange>*, v8::internal::ZoneMap<v8::base::Vector<unsigned int const>, v8::internal::RegExpTree*, v8::internal::CharacterClassStringLess>*, v8::internal::Zone*, bool)) in archive ../../../js/src/build/libjs_static.a
>>> referenced by regexp-parser.cc:2224 (/build/firefox-136.0/js/src/irregexp/imported/regexp-parser.cc:2224)
>>>               Unified_cpp_js_src_irregexp1.o:(v8::internal::(anonymous namespace)::RegExpParserImpl<unsigned char>::TryParseCharacterClassEscape(unsigned int, v8::internal::(anonymous namespace)::InClassEscapeState, v8::internal::ZoneList<v8::internal::CharacterRange>*, v8::internal::ZoneMap<v8::base::Vector<unsigned int const>, v8::internal::RegExpTree*, v8::internal::CharacterClassStringLess>*, v8::internal::Zone*, bool)) in archive ../../../js/src/build/libjs_static.a
>>> referenced by regexp-parser.cc:2249 (/build/firefox-136.0/js/src/irregexp/imported/regexp-parser.cc:2249)
>>>               Unified_cpp_js_src_irregexp1.o:(v8::internal::(anonymous namespace)::RegExpParserImpl<char16_t>::TryParseCharacterClassEscape(unsigned int, v8::internal::(anonymous namespace)::InClassEscapeState, v8::internal::ZoneList<v8::internal::CharacterRange>*, v8::internal::ZoneMap<v8::base::Vector<unsigned int const>, v8::internal::RegExpTree*, v8::internal::CharacterClassStringLess>*, v8::internal::Zone*, bool)) in archive ../../../js/src/build/libjs_static.a
>>> referenced 1 more times

ld.lld: error: undefined symbol: u_foldCase_76
>>> referenced by regexp-parser.cc:2645 (/build/firefox-136.0/js/src/irregexp/imported/regexp-parser.cc:2645)
>>>               Unified_cpp_js_src_irregexp1.o:(v8::internal::(anonymous namespace)::RegExpParserImpl<unsigned char>::ParseClassSetOperand(v8::internal::(anonymous namespace)::RegExpBuilder const*, v8::internal::(anonymous namespace)::ClassSetOperandType*, v8::internal::ZoneList<v8::internal::CharacterRange>*, v8::internal::ZoneMap<v8::base::Vector<unsigned int const>, v8::internal::RegExpTree*, v8::internal::CharacterClassStringLess>*, unsigned int*)) in archive ../../../js/src/build/libjs_static.a
>>> referenced by regexp-parser.cc:1981 (/build/firefox-136.0/js/src/irregexp/imported/regexp-parser.cc:1981)
>>>               Unified_cpp_js_src_irregexp1.o:(v8::internal::(anonymous namespace)::(anonymous namespace)::LookupPropertyValueName(UProperty, char const*, bool, v8::internal::ZoneList<v8::internal::CharacterRange>*, v8::internal::ZoneMap<v8::base::Vector<unsigned int const>, v8::internal::RegExpTree*, v8::internal::CharacterClassStringLess>*, JS::RegExpFlags, v8::internal::Zone*)) in archive ../../../js/src/build/libjs_static.a
>>> referenced by regexp-parser.cc:2645 (/build/firefox-136.0/js/src/irregexp/imported/regexp-parser.cc:2645)
>>>               Unified_cpp_js_src_irregexp1.o:(v8::internal::(anonymous namespace)::RegExpParserImpl<char16_t>::ParseClassSetOperand(v8::internal::(anonymous namespace)::RegExpBuilder const*, v8::internal::(anonymous namespace)::ClassSetOperandType*, v8::internal::ZoneList<v8::internal::CharacterRange>*, v8::internal::ZoneMap<v8::base::Vector<unsigned int const>, v8::internal::RegExpTree*, v8::internal::CharacterClassStringLess>*, unsigned int*)) in archive ../../../js/src/build/libjs_static.a
>>> referenced 3 more times
