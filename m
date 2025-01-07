From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: jackett
Date: Tue, 07 Jan 2025 15:54:06 +0000
Message-ID: <371837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371837
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build *jackett*

## Build log

Build Log
```bash
this derivation will be built:
  /nix/store/y4sw2a0kgk7c3jp41iy6l6qh5b9d1gx8-jackett-0.22.1109.drv
building '/nix/store/y4sw2a0kgk7c3jp41iy6l6qh5b9d1gx8-jackett-0.22.1109.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/7jv2yqlc07pjz9smm7qvmij6cql3jlhf-source
source root is source
Running phase: patchPhase
Running phase: configureNuget
The template "NuGet Config" was created successfully.

Processing post-creation actions...


Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Executing dotnetConfigureHook
  Determining projects to restore...
  Restored /build/source/src/DateTimeRoutines/DateTimeRoutines.csproj (in 175 ms).
  Restored /build/source/src/Jackett.Common/Jackett.Common.csproj (in 189 ms).
  Restored /build/source/src/Jackett.Server/Jackett.Server.csproj (in 335 ms).
  Determining projects to restore...
  Restored /build/source/src/Jackett.Test/Jackett.Test.csproj (in 441 ms).
  3 of 4 projects are up-to-date for restore.
Finished dotnetConfigureHook
Running phase: buildPhase
Executing dotnetBuildHook
  DateTimeRoutines -> /build/source/src/DateTimeRoutines/bin/Release/netstandard2.0/DateTimeRoutines.dll
  Jackett.Common -> /build/source/src/Jackett.Common/bin/Release/netstandard2.0/Jackett.Common.dll
  Jackett.Server -> /build/source/src/Jackett.Server/bin/Release/net462/linux-x64/JackettConsole.exe
  Jackett.Server -> /build/source/src/Jackett.Server/bin/Release/net8.0/linux-x64/jackett.dll

Build succeeded.
    0 Warning(s)
    0 Error(s)

Time Elapsed 00:00:04.91
  DateTimeRoutines -> /build/source/src/DateTimeRoutines/bin/Release/netstandard2.0/DateTimeRoutines.dll
  Jackett.Common -> /build/source/src/Jackett.Common/bin/Release/netstandard2.0/Jackett.Common.dll
  Jackett.Server -> /build/source/src/Jackett.Server/bin/Release/net462/linux-x64/JackettConsole.exe
  Jackett.Server -> /build/source/src/Jackett.Server/bin/Release/net8.0/linux-x64/jackett.dll
  Jackett.Test -> /build/source/src/Jackett.Test/bin/Release/net462/linux-x64/Jackett.Test.dll
  Jackett.Test -> /build/source/src/Jackett.Test/bin/Release/net8.0/linux-x64/Jackett.Test.dll

Build succeeded.
    0 Warning(s)
    0 Error(s)

Time Elapsed 00:00:03.44
Finished dotnetBuildHook
Running phase: checkPhase
Executing dotnetCheckHook
Test run for /build/source/src/Jackett.Test/bin/Release/net8.0/linux-x64/Jackett.Test.dll (.NETCoreApp,Version=v8.0)
VSTest version 17.11.1 (x64)

Starting test execution, please wait...
A total of 1 test files matched the specified pattern.
NUnit Adapter 4.5.0.0: Test execution started
Running all tests in /build/source/src/Jackett.Test/bin/Release/net8.0/linux-x64/Jackett.Test.dll
   NUnit3TestExecutor discovered 239 of 239 NUnit test cases using Current Discovery mode, Non-Explicit run
  Passed LoadAndParseAllCardigannDefinitions [1 s]
  Passed WebUtilityHelpers_UrlDecode_BadDecodes [1 ms]
  Passed WebUtilityHelpers_UrlDecode_CorrectlyDecodes [2 ms]
  Passed WebUtilityHelpers_UrlEncode_BadEncodes [< 1 ms]
  Passed WebUtilityHelpers_UrlEncode_CorrectlyEncodes [< 1 ms]
  Passed TestAddCategoryMapping [7 ms]
  Passed TestAddMultiCategoryMapping [< 1 ms]
  Passed TestConstructor [1 ms]
  Passed TestFilterResultsCategories [4 ms]
  Passed TestFilterResultsLimit [< 1 ms]
  Passed TestFixResultsMagnet [5 ms]
  Passed TestFixResultsOriginPublishDate [< 1 ms]
  Passed TestMapTorznabCapsToTrackers [< 1 ms]
  Passed TestMapTrackerCatDescToNewznab [1 ms]
  Passed TestMapTrackerCatToNewznab [< 1 ms]
  Failed TestCardigannHtmlAsync [172 ms]
  Error Message:
     Expected: 2022
  But was:  2023

  Stack Trace:
     at Jackett.Test.Common.Indexers.CardigannIndexerHtmlTests.TestCardigannHtmlAsync() in ./Jackett.Test/Common/Indexers/CardigannIndexerHtmlTests.cs:line 57
   at NUnit.Framework.Internal.TaskAwaitAdapter.GenericAdapter`1.BlockUntilCompleted()
   at NUnit.Framework.Internal.MessagePumpStrategy.NoMessagePumpStrategy.WaitForCompletion(AwaitAdapter awaiter)
   at NUnit.Framework.Internal.AsyncToSyncAdapter.Await(Func`1 invoke)
   at NUnit.Framework.Internal.Commands.TestMethodCommand.RunTestMethod(TestExecutionContext context)
   at NUnit.Framework.Internal.Commands.TestMethodCommand.Execute(TestExecutionContext context)
   at NUnit.Framework.Internal.Execution.SimpleWorkItem.<>c__DisplayClass4_0.<PerformWork>b__0()
   at NUnit.Framework.Internal.ContextUtils.<>c__DisplayClass1_0`1.<DoIsolated>b__0(Object _)

1)    at Jackett.Test.Common.Indexers.CardigannIndexerHtmlTests.TestCardigannHtmlAsync() in ./Jackett.Test/Common/Indexers/CardigannIndexerHtmlTests.cs:line 57
   at System.Runtime.CompilerServices.AsyncTaskMethodBuilder`1.AsyncStateMachineBox`1.ExecutionContextCallback(Object s)


  Passed TestCardigannJsonAsync [90 ms]
  Passed TestCardigannTorznabCategories [3 ms]
  Passed TestTitleParsing("Tokyo Revengers") [< 1 ms]
  Passed TestTitleParsing("Tokyo Revengers - 02") [< 1 ms]
  Passed TestTitleParsing("Mairimashita! Iruma-kun 2nd Season - 01") [< 1 ms]
  Passed TestTitleParsing("Seijo no Maryoku wa Bannou Desu - 02 v2 (Multi)") [< 1 ms]
  Passed TestTitleParsing("Yuukoku no Moriarty Part 2 - 01 (Multi)") [< 1 ms]
  Passed TestTitleParsing("Терапия / Shrinking / Сезон: 1 / серии: 1-2 из 10 (Джеймс Понсольдт) [2023, США, комедия, WEB-DLRip] Dub (Iyuno-SDI Group) + Original + Sub Rus",System.Collections.Generic.List`1[System.Int32],False,False,False) [25 ms]
  Passed TestTitleParsing("Новичок / Новобранец / The Rookie / сезон: 5 / Серии: 1-14 из ?? (Майкл Гои, Билл Роу) [2022, США, боевик, драма, криминал, WEB-DLRip] MVO (LostFilm) + Original",System.Collections.Generic.List`1[System.Int32],False,False,False) [23 ms]
  Passed TestTitleParsing("Красный яр / Сезон: 1-8 (Михаил Вассербаум) [2022, детектив, WEBRip-AVC]",System.Collections.Generic.List`1[System.Int32],False,False,False) [38 ms]
  Passed TestTitleParsing("Просто Михалыч / Эпизод: 1-5 из ХХ (Евгений Корчагин) [2022, комедия, WEBRip 720p]",System.Collections.Generic.List`1[System.Int32],False,False,False) [21 ms]
  Passed TestTitleParsing("Открывай, полиция! / Выпуски: 1,2 (Сергей Гинзбург) [2022, комедия, WEBRip]",System.Collections.Generic.List`1[System.Int32],False,False,False) [24 ms]
  Passed TestTitleParsing("Терапия / Shrinking / Сезон: 1 / серии: 1-2 из 10 (Джеймс Понсольдт) [2023, США, комедия, WEB-DLRip] Dub (Iyuno-SDI Group) + Original + Sub Rus",System.Collections.Generic.List`1[System.Int32],True,False,False) [29 ms]
  Passed TestTitleParsing("Новичок / Новобранец / The Rookie / сезон: 5 / Серии: 1-14 из ?? (Майкл Гои, Билл Роу) [2022, США, боевик, драма, криминал, WEB-DLRip] MVO (LostFilm) + Original",System.Collections.Generic.List`1[System.Int32],True,False,False) [25 ms]
  Passed TestTitleParsing("Красный яр / Сезон: 1-8 (Михаил Вассербаум) [2022, детектив, WEBRip-AVC]",System.Collections.Generic.List`1[System.Int32],True,False,False) [40 ms]
  Passed TestTitleParsing("Просто Михалыч / Эпизод: 1-5 из ХХ (Евгений Корчагин) [2022, комедия, WEBRip 720p]",System.Collections.Generic.List`1[System.Int32],True,False,False) [24 ms]
  Passed TestTitleParsing("Открывай, полиция! / Выпуски: 1,2 (Сергей Гинзбург) [2022, комедия, WEBRip]",System.Collections.Generic.List`1[System.Int32],True,False,False) [27 ms]
  Passed TestTitleParsing("Терапия / Shrinking / Сезон: 1 / Серии: 1-2 из 10 (Джеймс Понсольдт) [2023, США, комедия, WEB-DLRip] Dub (Iyuno-SDI Group) + Original + Sub Rus",System.Collections.Generic.List`1[System.Int32],True,False,True) [27 ms]
  Passed TestTitleParsing("Новичок / Новобранец / The Rookie / Сезон: 5 / Серии: 1-14 из ?? (Майкл Гои, Билл Роу) [2022, США, боевик, драма, криминал, WEB-DLRip] MVO (LostFilm) + Original",System.Collections.Generic.List`1[System.Int32],True,False,True) [27 ms]
  Passed TestTitleParsing("Терапия / Shrinking / Сезон: 1 / Серии: 1-2 из 10 (Джеймс Понсольдт) [2023, США, комедия, WEB-DLRip] Dub (Iyuno-SDI Group) + Original + Sub Rus",System.Collections.Generic.List`1[System.Int32],True,True,False) [26 ms]
  Passed TestTitleParsing("Новичок / Новобранец / The Rookie / Сезон: 5 / Серии: 1-14 из ХХ (Майкл Гои, Билл Роу) [2022, США, боевик, драма, криминал, WEB-DLRip] MVO (LostFilm) + Original",System.Collections.Generic.List`1[System.Int32],True,True,False) [27 ms]
  Passed TestTitleParsing("Терапия / Shrinking / Сезон: 1 / Серии: 1-2 из 10 (Джеймс Понсольдт) [2023, США, комедия, WEB-DLRip] Dub (Iyuno-SDI Group) + Original + Sub Rus",System.Collections.Generic.List`1[System.Int32],True,True,True) [25 ms]
  Passed TestTitleParsing("Новичок / Новобранец / The Rookie / Сезон: 5 / Серии: 1,14 из ?? (Майкл Гои, Билл Роу) [2022, США, боевик, драма, криминал, WEB-DLRip] MVO (LostFilm) + Original",System.Collections.Generic.List`1[System.Int32],True,True,True) [26 ms]
  Passed TestTitleParsing("Терапия / Shrinking / Сезон: 1 / Серии: 1-2 из 10 (Джеймс Понсольдт) [2023, США, комедия, WEB-DLRip] Dub (Iyuno-SDI Group) + Original + Sub Rus",System.Collections.Generic.List`1[System.Int32],False,True,False) [22 ms]
  Passed TestTitleParsing("Новичок / Новобранец / The Rookie / Сезон: 5 / Серии: 1,14 из ХХ (Майкл Гои, Билл Роу) [2022, США, боевик, драма, криминал, WEB-DLRip] MVO (LostFilm) + Original",System.Collections.Generic.List`1[System.Int32],False,True,False) [23 ms]
  Passed TestTitleParsing("Стать любимой собачкой / Inu ni Nattara Suki na Hito ni Hirowareta / My Life as Inukai-san's Dog [TV+Special] [12+2 из 12+2] [JAP+Sub] [2023, комедия, этти, BDRip] [1080p]",System.Collections.Generic.List`1[System.Int32],True,False,True) [21 ms]
  Passed TestTitleParsing("Стать любимой собачкой / Inu ni Nattara Suki na Hito ni Hirowareta / My Life as Inukai-san's Dog [TV+Special] [12+2 из 12+2] [JAP+Sub] [2023, комедия, этти, BDRip] [1080p]",System.Collections.Generic.List`1[System.Int32],True,True,False) [30 ms]
  Passed TestTitleParsing("Стать любимой собачкой / Inu ni Nattara Suki na Hito ni Hirowareta / My Life as Inukai-san's Dog [TV+Special] [12+2 из 12+2] [JAP+Sub] [2023, комедия, этти, BDRip] [1080p]",System.Collections.Generic.List`1[System.Int32],True,True,True) [19 ms]
  Passed TestTitleParsing("Стать любимой собачкой / Inu ni Nattara Suki na Hito ni Hirowareta / My Life as Inukai-san's Dog [TV+Special] [12+2 из 12+2] [JAP+Sub] [2023, комедия, этти, BDRip] [1080p]",System.Collections.Generic.List`1[System.Int32],False,True,False) [15 ms]
  Passed TestTitleParsing("Стать любимой собачкой / Inu ni Nattara Suki na Hito ni Hirowareta / My Life as Inukai-san's Dog [TV+Special] [12+2 из 12+2] [JAP+Sub] [2023, комедия, этти, BDRip] [1080p]",System.Collections.Generic.List`1[System.Int32],True,False,False) [18 ms]
  Passed TestTitleParsing("Правдива терапія (Сезон 1, серії 1-2) / Shrinking (Season 1, episodes 1-2) (2023) WEBRip 1080p Ukr/Eng",System.Collections.Generic.List`1[System.Int32],True) [41 ms]
  Passed TestTitleParsing("Ші-Ра та принцеси могутності (сезон 1-2, серій 14 з 20) / She-Ra and the Princesses of Power (seasons 1-2, episodes 14 of 20) (2018) WEBRip 1080p",System.Collections.Generic.List`1[System.Int32],True) [27 ms]
  Passed TestTitleParsing("А інші сгорять у пеклі (Сезон 1, Серія 3) / Everyone Else Burns (Season 1, Episode 3) (2023) WEB-DL 1080p Ukr/Eng | Sub Ukr/Eng",System.Collections.Generic.List`1[System.Int32],True) [41 ms]
  Passed TestTitleParsing("У тілі (Сезон 2, Епізод 1,2 з ХХ) / In the flesh (Season 2, episodes 1,2 of XX) (2014) 1080p BDRip Eng | sub Ukr",System.Collections.Generic.List`1[System.Int32],True) [32 ms]
  Passed TestTitleParsing("Правдива терапія (Сезон 1, серії 1-2) / Shrinking (Season 1, episodes 1-2) (2023) WEBRip 1080p Ukr/Eng",System.Collections.Generic.List`1[System.Int32],False) [36 ms]
  Passed TestTitleParsing("Ші-Ра та принцеси могутності (сезон 1-2, серій 14 з 20) / She-Ra and the Princesses of Power (seasons 1-2, episodes 14 of 20) (2018) WEBRip 1080p",System.Collections.Generic.List`1[System.Int32],False) [26 ms]
  Passed TestTitleParsing("А інші сгорять у пеклі (Сезон 1, Серія 3) / Everyone Else Burns (Season 1, Episode 3) (2023) WEB-DL 1080p Ukr/Eng | Sub Ukr/Eng",System.Collections.Generic.List`1[System.Int32],False) [36 ms]
  Passed TestTitleParsing("У тілі (Сезон 2, Епізод 1,2 з ХХ) / In the flesh (Season 2, episodes 1,2 of XX) (2014) 1080p BDRip Eng | sub Ukr",System.Collections.Generic.List`1[System.Int32],False) [29 ms]
  Passed TestToTorznabQuery("The.Good.Lord.S01E05.720p.WEB.H264-CAKES","The.Good.Lord.S01E05.720p.WEB.H264-CAKES",null,null) [8 ms]
  Passed TestToTorznabQuery("The.Good.Lord.S01E05.","The.Good.Lord.S01E05.",null,null) [< 1 ms]
  Passed TestToTorznabQuery("The.Good.Lord.S01E05","The.Good.Lord. S01E05",1,"5") [< 1 ms]
  Passed TestToTorznabQuery("The Good Lord S01E05","The Good Lord S01E05",1,"5") [< 1 ms]
  Passed TestToTorznabQuery("The Good Lord S01 E05","The Good Lord S01E05",1,"5") [< 1 ms]
  Passed TestToTorznabQuery("The Good Lord S01","The Good Lord S01",1,null) [< 1 ms]
  Passed TestToTorznabQuery("The Good Lord E05","The Good Lord",null,"5") [< 1 ms]
  Passed TestToTorznabQuery("The.Good.Lord.s01e05","The.Good.Lord.s01e05",null,null) [< 1 ms]
  Passed TestToTorznabQuery("The.Good.Lord.S01e05","The.Good.Lord.S01e05",null,null) [< 1 ms]
  Passed TestToTorznabQuery("The.Good.Lord.s01E05","The.Good.Lord.s01E05",null,null) [< 1 ms]
  Passed TestToTorznabQuery("The.Good.Lord.S1E5","The.Good.Lord.S1E5",null,null) [< 1 ms]
  Passed TestToTorznabQuery("The.Good.Lord.S11E5","The.Good.Lord.S11E5",null,null) [< 1 ms]
  Passed TestToTorznabQuery("The.Good.Lord.S1E15","The.Good.Lord.S1E15",null,null) [< 1 ms]
  Passed TestConstructor [1 ms]
  Passed TestConstructorWithCategories [< 1 ms]
  Passed TestXmlWithInvalidCharacters [8 ms]
  Passed TestAddCategoryMapping [< 1 ms]
  Passed TestConcat [< 1 ms]
  Passed TestConstructor [< 1 ms]
  Passed TestGetTorznabCategoryList [< 1 ms]
  Passed TestGetTorznabCategoryTree [< 1 ms]
  Passed TestGetTrackerCategories [< 1 ms]
  Passed TestMapTorznabCapsToTrackers [< 1 ms]
  Passed TestMapTrackerCatDescToNewznab [< 1 ms]
  Passed TestMapTrackerCatToNewznab [< 1 ms]
  Passed TestSupportedCategories [1 ms]
  Passed TestConstructors [< 1 ms]
  Passed TestParseBookSearchParams [< 1 ms]
  Passed TestParseCardigannSearchModes [< 1 ms]
  Passed TestParseMovieSearchParams [< 1 ms]
  Passed TestParseMusicSearchParams [< 1 ms]
  Passed TestParseTvSearchParams [< 1 ms]
  Passed TestTorznabCaps [3 ms]
  Passed TestTorznabCapsCategories [< 1 ms]
  Passed TestTorznabConcat [5 ms]
  Passed CookieDictionaryToHeaderGood [< 1 ms]
  Passed CookieDictionaryToHeaderMalformed1 [1 ms]
  Passed CookieDictionaryToHeaderMalformed2 [< 1 ms]
  Passed CookieDictionaryToHeaderNull [< 1 ms]
  Passed CookieHeaderToDictionaryDuplicateKeys [1 ms]
  Passed CookieHeaderToDictionaryGood [< 1 ms]
  Passed CookieHeaderToDictionaryMalformed [< 1 ms]
  Passed CookieHeaderToDictionaryNull [< 1 ms]
  Passed RemoveAllCookies [1 ms]
  Passed RemoveAllCookiesWithPaths [< 1 ms]
  Passed AssertFormattingDatesInvariant("pt-BR") [22 ms]
  Passed AssertFormattingDatesInvariant("en-US") [22 ms]
  Passed AssertParsingDateTimeGolang("2022-08-08 02:07:39 -02:00","2006-01-02 15:04:05 -07:00","yyyy-MM-dd HH:mm:ss zzz","2022-08-08 04:07:39 +00:00") [< 1 ms]
  Passed AssertParsingDateTimeGolang("2022-08-08 02:07:39 -02:00","yyyy-MM-dd HH:mm:ss zzz","yyyy-MM-dd HH:mm:ss zzz","2022-08-08 04:07:39 +00:00") [< 1 ms]
  Passed AssertParsingDateTimeGolang("2022-08-08 -02:00","2006-01-02 -07:00","yyyy-MM-dd zzz","2022-08-08 +00:00") [< 1 ms]
  Passed AssertParsingDateTimeGolang("2022-08-08 -02:00","yyyy-MM-dd zzz","yyyy-MM-dd zzz","2022-08-08 +00:00") [< 1 ms]
  Passed AssertParsingDateTimeGolang("02:07:39 -02:00","15:04:05 -07:00","HH:mm:ss zzz","04:07:39 +00:00") [< 1 ms]
  Passed AssertParsingDateTimeGolang("02:07:39 -02:00","HH:mm:ss zzz","HH:mm:ss zzz","04:07:39 +00:00") [< 1 ms]
  Passed AssertParsingDateTimeGolang("-02:00","zzz","zzz","+00:00") [< 1 ms]
  Passed AssertParsingDateTimeGolang("-02:00","-07:00","zzz","+00:00") [< 1 ms]
  Passed DateTimeToUnixTimestampTest [< 1 ms]
  Passed FromFuzzyTimeTest [211 ms]
  Passed FromTimeAgoTest [1 ms]
  Passed FromUnknownTest [140 ms]
  Failed ParseDateTimeGoLangTest [1 ms]
  Error Message:
     Expected: 2023-09-14 07:00:00
  But was:  2024-09-14 07:00:00

  Stack Trace:
     at Jackett.Test.Common.Utils.DateTimeUtilTests.ParseDateTimeGoLangTest() in ./Jackett.Test/Common/Utils/DateTimeUtilTests.cs:line 163

1)    at Jackett.Test.Common.Utils.DateTimeUtilTests.ParseDateTimeGoLangTest() in ./Jackett.Test/Common/Utils/DateTimeUtilTests.cs:line 163


  Passed UnixTimestampToDateTimeTest [< 1 ms]
  Passed TestJackettVersion [< 1 ms]
  Passed Ctor_EmptyID_ThrowsException [< 1 ms]
  Passed Ctor_NullID_ThrowsException [< 1 ms]
  Passed Ctor_WhitespaceID_ThrowsException [< 1 ms]
  Passed FromFilter_CaseInsensitivePrefixSource [< 1 ms]
  Passed FromFilter_EmptyArgsSource_Null [< 1 ms]
  Passed FromFilter_EmptySource_Null [< 1 ms]
  Passed FromFilter_NoArgsSource_Null [< 1 ms]
  Passed FromFilter_NullSource_Null [< 1 ms]
  Passed FromFilter_SourceWithArgs [< 1 ms]
  Passed FromFilter_WhitespaceSource_Null [< 1 ms]
  Passed FromFilter_WrongSource_Null [< 1 ms]
  Passed Ctor_EmptyFilters_ThrowsException [< 1 ms]
  Passed Ctor_NoFilters_ThrowsException [< 1 ms]
  Passed Ctor_NullFilters_ThrowsException [< 1 ms]
  Passed Ctor_WithDuplicatedPrefixFilter_ThrowsException [< 1 ms]
  Passed Ctor_WithNullFilter_ThrowsException [< 1 ms]
  Passed SingleSource [< 1 ms]
  Passed SingleSource_AndOperator [< 1 ms]
  Passed SingleSource_NotOperator [< 1 ms]
  Passed SingleSource_OperatorPrecedence [< 1 ms]
  Passed SingleSource_OrOperator [< 1 ms]
  Passed CaseInsensitiveSource_CaseInsensitiveFilter [< 1 ms]
  Passed LanguageWithoutRegion [< 1 ms]
  Passed EmptyStatus_ThrowsException [< 1 ms]
  Passed FailedFilter_CaseInsensitiveSource [< 1 ms]
  Passed FailingFilter [< 1 ms]
  Passed HealthyFilter [< 1 ms]
  Passed InvalidStatus_ThrowsException [< 1 ms]
  Passed NullStatus_ThrowsException [< 1 ms]
  Passed PassedFilter_CaseInsensitiveSource [< 1 ms]
  Passed UnknownFilter [< 1 ms]
  Passed UnknownFilter_CaseInsensitiveSource [< 1 ms]
  Passed CaseInsensitiveFilter [< 1 ms]
  Passed ContainsTagId [3 ms]
  Passed EmptyStatus_ThrowsException [< 1 ms]
  Passed FailedFilter [< 1 ms]
  Passed FailedFilter_CaseInsensitiveSource [< 1 ms]
  Passed InvalidStatus_ThrowsException [< 1 ms]
  Passed NullStatus_ThrowsException [< 1 ms]
  Passed PassedFilter [< 1 ms]
  Passed PassedFilter_CaseInsensitiveSource [< 1 ms]
  Passed CaseInsensitiveSource_CaseInsensitiveFilter [< 1 ms]
  Passed PartialType [< 1 ms]
  Passed TestInfoHashToPublicMagnet [1 ms]
  Passed TestMagnetToInfoHash [< 1 ms]
  Passed should_parse_quality_from_title("Chuck.S04E05.HDTV.XviD-LOL",5030) [102 ms]
  Passed should_parse_quality_from_title("Gold.Rush.S04E05.Garnets.or.Gold.REAL.REAL.PROPER.HDTV.x264-W4F",5030) [4 ms]
  Passed should_parse_quality_from_title("Chuck.S03E17.REAL.PROPER.720p.HDTV.x264-ORENJI-RP",5040) [5 ms]
  Passed should_parse_quality_from_title("Covert.Affairs.S05E09.REAL.PROPER.HDTV.x264-KILLERS",5030) [2 ms]
  Passed should_parse_quality_from_title("Mythbusters.S14E01.REAL.PROPER.720p.HDTV.x264-KILLERS",5040) [2 ms]
  Passed should_parse_quality_from_title("Orange.Is.the.New.Black.s02e06.real.proper.720p.webrip.x264-2hd",5040) [8 ms]
  Passed should_parse_quality_from_title("Top.Gear.S21E07.Super.Duper.Real.Proper.HDTV.x264-FTP",5030) [2 ms]
  Passed should_parse_quality_from_title("Top.Gear.S21E07.PROPER.HDTV.x264-RiVER-RP",5030) [2 ms]
  Passed should_parse_quality_from_title("House.S07E11.PROPER.REAL.RERIP.1080p.BluRay.x264-TENEIGHTY",5040) [2 ms]
  Passed should_parse_quality_from_title("The.Blacklist.S02E05",5000) [3 ms]
  Passed should_parse_quality_from_title("The.IT.Crowd.S01.DVD.REMUX.DD2.0.MPEG2-DTG",5030) [2 ms]
  Passed invalid_rss_should_parse_after_removing_invalid_chars [14 ms]
  Passed should_normalize_multiple_spaces(" some  string ","some string") [< 1 ms]
  Passed should_parse_double_from_string("1.0",1.0d) [< 1 ms]
  Passed should_parse_double_from_string("1.1",1.1d) [< 1 ms]
  Passed should_parse_double_from_string("1000 grabs",1000.0d) [< 1 ms]
  Passed should_parse_double_from_string("2.222",2.222d) [< 1 ms]
  Passed should_parse_double_from_string("2,222",2.222d) [< 1 ms]
  Passed should_parse_double_from_string("2.222,22",2222.22d) [< 1 ms]
  Passed should_parse_double_from_string("2,222.22",2222.22d) [< 1 ms]
  Passed should_parse_double_from_string("2 222",2222.0d) [< 1 ms]
  Passed should_parse_double_from_string("2,22",2.22d) [< 1 ms]
  Passed should_parse_full_imdb_id_from_string("tt0183790","tt0183790") [1 ms]
  Passed should_parse_full_imdb_id_from_string("0183790","tt0183790") [< 1 ms]
  Passed should_parse_full_imdb_id_from_string("183790","tt0183790") [< 1 ms]
  Passed should_parse_full_imdb_id_from_string("tt10001870","tt10001870") [< 1 ms]
  Passed should_parse_full_imdb_id_from_string("10001870","tt10001870") [< 1 ms]
  Passed should_parse_full_imdb_id_from_string("tt",null) [< 1 ms]
  Passed should_parse_full_imdb_id_from_string("tt0",null) [< 1 ms]
  Passed should_parse_full_imdb_id_from_string("abc",null) [< 1 ms]
  Passed should_parse_full_imdb_id_from_string("abc0",null) [< 1 ms]
  Passed should_parse_full_imdb_id_from_string("0",null) [< 1 ms]
  Passed should_parse_full_imdb_id_from_string("",null) [< 1 ms]
  Passed should_parse_full_imdb_id_from_string(null,null) [< 1 ms]
  Passed should_parse_int_from_string("1",1) [< 1 ms]
  Passed should_parse_int_from_string("11",11) [< 1 ms]
  Passed should_parse_int_from_string("1000 grabs",1000) [< 1 ms]
  Passed should_parse_int_from_string("2.222",2222) [< 1 ms]
  Passed should_parse_int_from_string("2,222",2222) [< 1 ms]
  Passed should_parse_int_from_string("2 222",2222) [< 1 ms]
  Passed should_parse_int_from_string("2,22",222) [< 1 ms]
  Passed should_parse_long_from_string(null,null) [4 ms]
  Passed should_parse_long_from_string("",null) [< 1 ms]
  Passed should_parse_long_from_string("1",1) [< 1 ms]
  Passed should_parse_long_from_string("1000 grabs",1000) [< 1 ms]
  Passed should_parse_long_from_string("asdf123asdf",123) [< 1 ms]
  Passed should_parse_long_from_string("asdf123asdf456asdf",123) [< 1 ms]
  Passed should_parse_size("1023.4 KB",1047961) [< 1 ms]
  Passed should_parse_size("1023.4 MB",1073112704) [< 1 ms]
  Passed should_parse_size("1,023.4 MB",1073112704) [< 1 ms]
  Passed should_parse_size("1.023,4 MB",1073112704) [< 1 ms]
  Passed should_parse_size("1 023,4 MB",1073112704) [< 1 ms]
  Passed should_parse_size("1.023.4 MB",1073112704) [< 1 ms]
  Passed should_parse_size("1023.4 GB",1098867408896L) [< 1 ms]
  Passed should_parse_size("1023.4 TB",1125240226709504L) [< 1 ms]
  Passed ResureRedirectIsFullyQualified_makes_redicts_fully_qualified [3 ms]
  Passed FindSubstringsBetween_NestedEntries_Succeeds [4 ms]
  Passed FindSubstringsBetween_ValidEntries_Succeeds [< 1 ms]
  Passed GetQueryStringTests [< 1 ms]
  Passed ToEnumerableTest [< 1 ms]
  Passed should_combine_uri("abc://host.com:8080/root/file.xml","relative/path","abc://host.com:8080/root/relative/path") [< 1 ms]
  Passed should_combine_uri("abc://host.com:8080/root/file.xml","/relative/path","abc://host.com:8080/relative/path") [< 1 ms]
  Passed should_combine_uri("abc://host.com:8080/root/file.xml?query=1#fragment","relative/path","abc://host.com:8080/root/relative/path") [< 1 ms]
  Passed should_combine_uri("abc://host.com:8080/root/file.xml?query=1#fragment","/relative/path","abc://host.com:8080/relative/path") [< 1 ms]
  Passed should_combine_uri("abc://host.com:8080/root/api","relative/path","abc://host.com:8080/root/relative/path") [< 1 ms]
  Passed should_combine_uri("abc://host.com:8080/root/api","/relative/path","abc://host.com:8080/relative/path") [< 1 ms]
  Passed should_combine_uri("abc://host.com:8080/root/api/","relative/path","abc://host.com:8080/root/api/relative/path") [< 1 ms]
  Passed should_combine_uri("abc://host.com:8080/root/api/","/relative/path","abc://host.com:8080/relative/path") [< 1 ms]
  Passed should_combine_uri("abc://host.com:8080/root/api/","//otherhost.com/path","abc://otherhost.com/path") [< 1 ms]
  Passed should_combine_uri("abc://host.com:8080/root/api/","abc://otherhost.com/api/path","abc://otherhost.com/api/path") [< 1 ms]
  Passed should_parse("abc://my_host.com:8080/root/api/") [< 1 ms]
  Passed should_parse("abc://my_host.com:8080//root/api/") [< 1 ms]
  Passed should_parse("abc://my_host.com:8080/root//api/") [< 1 ms]
NUnit Adapter 4.5.0.0: Test execution complete
  Passed should_parse("abc://[::1]:8080/root//api/") [< 1 ms]
  Passed Should_be_able_to_encrypt_and_decrypt [20 ms]
  Passed Default_data_folder_is_correct [5 ms]
  Passed should_clean_message("WebClient(HttpWebClient2).GetResultAsync(Method: POST Url: https://some-site.org/takelogin.php PostData: {username=mySecret, password=mySecret} RawBody: )") [36 ms]
  Passed should_clean_message("WebClient(HttpWebClient2).GetResultAsync(Method: GET Url: https://www.sharewood.tv/api/2b51db35e1910123321025a12b9933d2/last-torrents?)") [1 ms]

Test Run Failed.
Total tests: 239
     Passed: 237
     Failed: 2
 Total time: 3.9518 Seconds
Test run for /build/source/src/Jackett.Test/bin/Release/net462/linux-x64/Jackett.Test.dll (.NETFramework,Version=v4.6.2)
VSTest version 17.11.1 (x64)

Starting test execution, please wait...
A total of 1 test files matched the specified pattern.
NUnit Adapter 4.5.0.0: Test execution started
Running all tests in /build/source/src/Jackett.Test/bin/Release/net462/linux-x64/Jackett.Test.dll
   NUnit3TestExecutor discovered 239 of 239 NUnit test cases using Current Discovery mode, Non-Explicit run
  Passed LoadAndParseAllCardigannDefinitions [1 s]
  Passed WebUtilityHelpers_UrlDecode_BadDecodes [1 ms]
  Passed WebUtilityHelpers_UrlDecode_CorrectlyDecodes [69 ms]
  Passed WebUtilityHelpers_UrlEncode_BadEncodes [< 1 ms]
  Passed WebUtilityHelpers_UrlEncode_CorrectlyEncodes [1 ms]
  Passed TestAddCategoryMapping [9 ms]
  Passed TestAddMultiCategoryMapping [< 1 ms]
  Passed TestConstructor [1 ms]
  Passed TestFilterResultsCategories [10 ms]
  Passed TestFilterResultsLimit [1 ms]
  Passed TestFixResultsMagnet [8 ms]
  Passed TestFixResultsOriginPublishDate [< 1 ms]
  Passed TestMapTorznabCapsToTrackers [1 ms]
  Passed TestMapTrackerCatDescToNewznab [1 ms]
  Passed TestMapTrackerCatToNewznab [< 1 ms]
  Failed TestCardigannHtmlAsync [203 ms]
  Error Message:
     Expected: 2022
  But was:  2023

  Stack Trace:
    at Jackett.Test.Common.Indexers.CardigannIndexerHtmlTests.TestCardigannHtmlAsync () [0x001fa] in <c7f7001b76de4fd387e2046c55048af2>:0 
  at NUnit.Framework.Internal.TaskAwaitAdapter+GenericAdapter`1[T].BlockUntilCompleted () [0x00007] in <5cbb374274d647da9f5736053ff00dfc>:0 
  at NUnit.Framework.Internal.MessagePumpStrategy+NoMessagePumpStrategy.WaitForCompletion (NUnit.Framework.Internal.AwaitAdapter awaiter) [0x00001] in <5cbb374274d647da9f5736053ff00dfc>:0 
  at NUnit.Framework.Internal.AsyncToSyncAdapter.Await (System.Func`1[TResult] invoke) [0x00034] in <5cbb374274d647da9f5736053ff00dfc>:0 
  at NUnit.Framework.Internal.Commands.TestMethodCommand.RunTestMethod (NUnit.Framework.Internal.TestExecutionContext context) [0x00031] in <5cbb374274d647da9f5736053ff00dfc>:0 
  at NUnit.Framework.Internal.Commands.TestMethodCommand.Execute (NUnit.Framework.Internal.TestExecutionContext context) [0x00001] in <5cbb374274d647da9f5736053ff00dfc>:0 
  at NUnit.Framework.Internal.Execution.SimpleWorkItem+<>c__DisplayClass4_0.<PerformWork>b__0 () [0x00011] in <5cbb374274d647da9f5736053ff00dfc>:0 
  at NUnit.Framework.Internal.ContextUtils+<>c__DisplayClass1_0`1[T].<DoIsolated>b__0 (System.Object _) [0x00000] in <5cbb374274d647da9f5736053ff00dfc>:0 

1)   at Jackett.Test.Common.Indexers.CardigannIndexerHtmlTests.TestCardigannHtmlAsync () [0x00000] in <c7f7001b76de4fd387e2046c55048af2>:0 
  at System.Runtime.CompilerServices.AsyncMethodBuilderCore+MoveNextRunner.InvokeMoveNext (System.Object stateMachine) [0x00000] in <b9b75ae854a54323bf30d1ffd7f31a01>:0 


  Passed TestCardigannJsonAsync [151 ms]
  Passed TestCardigannTorznabCategories [5 ms]
  Passed TestTitleParsing("Tokyo Revengers") [3 ms]
  Passed TestTitleParsing("Tokyo Revengers - 02") [< 1 ms]
  Passed TestTitleParsing("Mairimashita! Iruma-kun 2nd Season - 01") [< 1 ms]
  Passed TestTitleParsing("Seijo no Maryoku wa Bannou Desu - 02 v2 (Multi)") [< 1 ms]
  Passed TestTitleParsing("Yuukoku no Moriarty Part 2 - 01 (Multi)") [< 1 ms]
  Passed TestTitleParsing("Терапия / Shrinking / Сезон: 1 / серии: 1-2 из 10 (Джеймс Понсольдт) [2023, США, комедия, WEB-DLRip] Dub (Iyuno-SDI Group) + Original + Sub Rus",System.Collections.Generic.List`1[System.Int32],False,False,False) [2 ms]
  Passed TestTitleParsing("Новичок / Новобранец / The Rookie / сезон: 5 / Серии: 1-14 из ?? (Майкл Гои, Билл Роу) [2022, США, боевик, драма, криминал, WEB-DLRip] MVO (LostFilm) + Original",System.Collections.Generic.List`1[System.Int32],False,False,False) [< 1 ms]
  Passed TestTitleParsing("Красный яр / Сезон: 1-8 (Михаил Вассербаум) [2022, детектив, WEBRip-AVC]",System.Collections.Generic.List`1[System.Int32],False,False,False) [< 1 ms]
  Passed TestTitleParsing("Просто Михалыч / Эпизод: 1-5 из ХХ (Евгений Корчагин) [2022, комедия, WEBRip 720p]",System.Collections.Generic.List`1[System.Int32],False,False,False) [< 1 ms]
  Passed TestTitleParsing("Открывай, полиция! / Выпуски: 1,2 (Сергей Гинзбург) [2022, комедия, WEBRip]",System.Collections.Generic.List`1[System.Int32],False,False,False) [< 1 ms]
  Passed TestTitleParsing("Терапия / Shrinking / Сезон: 1 / серии: 1-2 из 10 (Джеймс Понсольдт) [2023, США, комедия, WEB-DLRip] Dub (Iyuno-SDI Group) + Original + Sub Rus",System.Collections.Generic.List`1[System.Int32],True,False,False) [< 1 ms]
  Passed TestTitleParsing("Новичок / Новобранец / The Rookie / сезон: 5 / Серии: 1-14 из ?? (Майкл Гои, Билл Роу) [2022, США, боевик, драма, криминал, WEB-DLRip] MVO (LostFilm) + Original",System.Collections.Generic.List`1[System.Int32],True,False,False) [< 1 ms]
  Passed TestTitleParsing("Красный яр / Сезон: 1-8 (Михаил Вассербаум) [2022, детектив, WEBRip-AVC]",System.Collections.Generic.List`1[System.Int32],True,False,False) [2 ms]
  Passed TestTitleParsing("Просто Михалыч / Эпизод: 1-5 из ХХ (Евгений Корчагин) [2022, комедия, WEBRip 720p]",System.Collections.Generic.List`1[System.Int32],True,False,False) [< 1 ms]
  Passed TestTitleParsing("Открывай, полиция! / Выпуски: 1,2 (Сергей Гинзбург) [2022, комедия, WEBRip]",System.Collections.Generic.List`1[System.Int32],True,False,False) [< 1 ms]
  Passed TestTitleParsing("Терапия / Shrinking / Сезон: 1 / Серии: 1-2 из 10 (Джеймс Понсольдт) [2023, США, комедия, WEB-DLRip] Dub (Iyuno-SDI Group) + Original + Sub Rus",System.Collections.Generic.List`1[System.Int32],True,False,True) [1 ms]
  Passed TestTitleParsing("Новичок / Новобранец / The Rookie / Сезон: 5 / Серии: 1-14 из ?? (Майкл Гои, Билл Роу) [2022, США, боевик, драма, криминал, WEB-DLRip] MVO (LostFilm) + Original",System.Collections.Generic.List`1[System.Int32],True,False,True) [< 1 ms]
  Passed TestTitleParsing("Терапия / Shrinking / Сезон: 1 / Серии: 1-2 из 10 (Джеймс Понсольдт) [2023, США, комедия, WEB-DLRip] Dub (Iyuno-SDI Group) + Original + Sub Rus",System.Collections.Generic.List`1[System.Int32],True,True,False) [< 1 ms]
  Passed TestTitleParsing("Новичок / Новобранец / The Rookie / Сезон: 5 / Серии: 1-14 из ХХ (Майкл Гои, Билл Роу) [2022, США, боевик, драма, криминал, WEB-DLRip] MVO (LostFilm) + Original",System.Collections.Generic.List`1[System.Int32],True,True,False) [< 1 ms]
  Passed TestTitleParsing("Терапия / Shrinking / Сезон: 1 / Серии: 1-2 из 10 (Джеймс Понсольдт) [2023, США, комедия, WEB-DLRip] Dub (Iyuno-SDI Group) + Original + Sub Rus",System.Collections.Generic.List`1[System.Int32],True,True,True) [< 1 ms]
  Passed TestTitleParsing("Новичок / Новобранец / The Rookie / Сезон: 5 / Серии: 1,14 из ?? (Майкл Гои, Билл Роу) [2022, США, боевик, драма, криминал, WEB-DLRip] MVO (LostFilm) + Original",System.Collections.Generic.List`1[System.Int32],True,True,True) [2 ms]
  Passed TestTitleParsing("Терапия / Shrinking / Сезон: 1 / Серии: 1-2 из 10 (Джеймс Понсольдт) [2023, США, комедия, WEB-DLRip] Dub (Iyuno-SDI Group) + Original + Sub Rus",System.Collections.Generic.List`1[System.Int32],False,True,False) [< 1 ms]
  Passed TestTitleParsing("Новичок / Новобранец / The Rookie / Сезон: 5 / Серии: 1,14 из ХХ (Майкл Гои, Билл Роу) [2022, США, боевик, драма, криминал, WEB-DLRip] MVO (LostFilm) + Original",System.Collections.Generic.List`1[System.Int32],False,True,False) [< 1 ms]
  Passed TestTitleParsing("Стать любимой собачкой / Inu ni Nattara Suki na Hito ni Hirowareta / My Life as Inukai-san's Dog [TV+Special] [12+2 из 12+2] [JAP+Sub] [2023, комедия, этти, BDRip] [1080p]",System.Collections.Generic.List`1[System.Int32],True,False,True) [< 1 ms]
  Passed TestTitleParsing("Стать любимой собачкой / Inu ni Nattara Suki na Hito ni Hirowareta / My Life as Inukai-san's Dog [TV+Special] [12+2 из 12+2] [JAP+Sub] [2023, комедия, этти, BDRip] [1080p]",System.Collections.Generic.List`1[System.Int32],True,True,False) [< 1 ms]
  Passed TestTitleParsing("Стать любимой собачкой / Inu ni Nattara Suki na Hito ni Hirowareta / My Life as Inukai-san's Dog [TV+Special] [12+2 из 12+2] [JAP+Sub] [2023, комедия, этти, BDRip] [1080p]",System.Collections.Generic.List`1[System.Int32],True,True,True) [< 1 ms]
  Passed TestTitleParsing("Стать любимой собачкой / Inu ni Nattara Suki na Hito ni Hirowareta / My Life as Inukai-san's Dog [TV+Special] [12+2 из 12+2] [JAP+Sub] [2023, комедия, этти, BDRip] [1080p]",System.Collections.Generic.List`1[System.Int32],False,True,False) [< 1 ms]
  Passed TestTitleParsing("Стать любимой собачкой / Inu ni Nattara Suki na Hito ni Hirowareta / My Life as Inukai-san's Dog [TV+Special] [12+2 из 12+2] [JAP+Sub] [2023, комедия, этти, BDRip] [1080p]",System.Collections.Generic.List`1[System.Int32],True,False,False) [< 1 ms]
  Passed TestTitleParsing("Правдива терапія (Сезон 1, серії 1-2) / Shrinking (Season 1, episodes 1-2) (2023) WEBRip 1080p Ukr/Eng",System.Collections.Generic.List`1[System.Int32],True) [1 ms]
  Passed TestTitleParsing("Ші-Ра та принцеси могутності (сезон 1-2, серій 14 з 20) / She-Ra and the Princesses of Power (seasons 1-2, episodes 14 of 20) (2018) WEBRip 1080p",System.Collections.Generic.List`1[System.Int32],True) [< 1 ms]
  Passed TestTitleParsing("А інші сгорять у пеклі (Сезон 1, Серія 3) / Everyone Else Burns (Season 1, Episode 3) (2023) WEB-DL 1080p Ukr/Eng | Sub Ukr/Eng",System.Collections.Generic.List`1[System.Int32],True) [< 1 ms]
  Passed TestTitleParsing("У тілі (Сезон 2, Епізод 1,2 з ХХ) / In the flesh (Season 2, episodes 1,2 of XX) (2014) 1080p BDRip Eng | sub Ukr",System.Collections.Generic.List`1[System.Int32],True) [< 1 ms]
  Passed TestTitleParsing("Правдива терапія (Сезон 1, серії 1-2) / Shrinking (Season 1, episodes 1-2) (2023) WEBRip 1080p Ukr/Eng",System.Collections.Generic.List`1[System.Int32],False) [< 1 ms]
  Passed TestTitleParsing("Ші-Ра та принцеси могутності (сезон 1-2, серій 14 з 20) / She-Ra and the Princesses of Power (seasons 1-2, episodes 14 of 20) (2018) WEBRip 1080p",System.Collections.Generic.List`1[System.Int32],False) [< 1 ms]
  Passed TestTitleParsing("А інші сгорять у пеклі (Сезон 1, Серія 3) / Everyone Else Burns (Season 1, Episode 3) (2023) WEB-DL 1080p Ukr/Eng | Sub Ukr/Eng",System.Collections.Generic.List`1[System.Int32],False) [< 1 ms]
  Passed TestTitleParsing("У тілі (Сезон 2, Епізод 1,2 з ХХ) / In the flesh (Season 2, episodes 1,2 of XX) (2014) 1080p BDRip Eng | sub Ukr",System.Collections.Generic.List`1[System.Int32],False) [1 ms]
  Passed TestToTorznabQuery("The.Good.Lord.S01E05.720p.WEB.H264-CAKES","The.Good.Lord.S01E05.720p.WEB.H264-CAKES",null,null) [1 ms]
  Passed TestToTorznabQuery("The.Good.Lord.S01E05.","The.Good.Lord.S01E05.",null,null) [< 1 ms]
  Passed TestToTorznabQuery("The.Good.Lord.S01E05","The.Good.Lord. S01E05",1,"5") [1 ms]
  Passed TestToTorznabQuery("The Good Lord S01E05","The Good Lord S01E05",1,"5") [< 1 ms]
  Passed TestToTorznabQuery("The Good Lord S01 E05","The Good Lord S01E05",1,"5") [< 1 ms]
  Passed TestToTorznabQuery("The Good Lord S01","The Good Lord S01",1,null) [< 1 ms]
  Passed TestToTorznabQuery("The Good Lord E05","The Good Lord",null,"5") [< 1 ms]
  Passed TestToTorznabQuery("The.Good.Lord.s01e05","The.Good.Lord.s01e05",null,null) [< 1 ms]
  Passed TestToTorznabQuery("The.Good.Lord.S01e05","The.Good.Lord.S01e05",null,null) [< 1 ms]
  Passed TestToTorznabQuery("The.Good.Lord.s01E05","The.Good.Lord.s01E05",null,null) [< 1 ms]
  Passed TestToTorznabQuery("The.Good.Lord.S1E5","The.Good.Lord.S1E5",null,null) [< 1 ms]
  Passed TestToTorznabQuery("The.Good.Lord.S11E5","The.Good.Lord.S11E5",null,null) [< 1 ms]
  Passed TestToTorznabQuery("The.Good.Lord.S1E15","The.Good.Lord.S1E15",null,null) [< 1 ms]
  Passed TestConstructor [2 ms]
  Passed TestConstructorWithCategories [2 ms]
  Passed TestXmlWithInvalidCharacters [11 ms]
  Passed TestAddCategoryMapping [1 ms]
  Passed TestConcat [1 ms]
  Passed TestConstructor [< 1 ms]
  Passed TestGetTorznabCategoryList [1 ms]
  Passed TestGetTorznabCategoryTree [1 ms]
  Passed TestGetTrackerCategories [< 1 ms]
  Passed TestMapTorznabCapsToTrackers [< 1 ms]
  Passed TestMapTrackerCatDescToNewznab [< 1 ms]
  Passed TestMapTrackerCatToNewznab [< 1 ms]
  Passed TestSupportedCategories [2 ms]
  Passed TestConstructors [< 1 ms]
  Passed TestParseBookSearchParams [1 ms]
  Passed TestParseCardigannSearchModes [< 1 ms]
  Passed TestParseMovieSearchParams [1 ms]
  Passed TestParseMusicSearchParams [1 ms]
  Passed TestParseTvSearchParams [1 ms]
  Passed TestTorznabCaps [5 ms]
  Passed TestTorznabCapsCategories [1 ms]
  Passed TestTorznabConcat [4 ms]
  Passed CookieDictionaryToHeaderGood [< 1 ms]
  Passed CookieDictionaryToHeaderMalformed1 [1 ms]
  Passed CookieDictionaryToHeaderMalformed2 [< 1 ms]
  Passed CookieDictionaryToHeaderNull [< 1 ms]
  Passed CookieHeaderToDictionaryDuplicateKeys [2 ms]
  Passed CookieHeaderToDictionaryGood [< 1 ms]
  Passed CookieHeaderToDictionaryMalformed [< 1 ms]
  Passed CookieHeaderToDictionaryNull [< 1 ms]
  Passed RemoveAllCookies [7 ms]
  Passed RemoveAllCookiesWithPaths [1 ms]
  Passed AssertFormattingDatesInvariant("pt-BR") [1 ms]
  Passed AssertFormattingDatesInvariant("en-US") [< 1 ms]
  Passed AssertParsingDateTimeGolang("2022-08-08 02:07:39 -02:00","2006-01-02 15:04:05 -07:00","yyyy-MM-dd HH:mm:ss zzz","2022-08-08 04:07:39 +00:00") [3 ms]
  Passed AssertParsingDateTimeGolang("2022-08-08 02:07:39 -02:00","yyyy-MM-dd HH:mm:ss zzz","yyyy-MM-dd HH:mm:ss zzz","2022-08-08 04:07:39 +00:00") [< 1 ms]
  Passed AssertParsingDateTimeGolang("2022-08-08 -02:00","2006-01-02 -07:00","yyyy-MM-dd zzz","2022-08-08 +00:00") [< 1 ms]
  Passed AssertParsingDateTimeGolang("2022-08-08 -02:00","yyyy-MM-dd zzz","yyyy-MM-dd zzz","2022-08-08 +00:00") [< 1 ms]
  Passed AssertParsingDateTimeGolang("02:07:39 -02:00","15:04:05 -07:00","HH:mm:ss zzz","04:07:39 +00:00") [< 1 ms]
  Passed AssertParsingDateTimeGolang("02:07:39 -02:00","HH:mm:ss zzz","HH:mm:ss zzz","04:07:39 +00:00") [< 1 ms]
  Passed AssertParsingDateTimeGolang("-02:00","zzz","zzz","+00:00") [< 1 ms]
  Passed AssertParsingDateTimeGolang("-02:00","-07:00","zzz","+00:00") [< 1 ms]
  Passed DateTimeToUnixTimestampTest [< 1 ms]
  Passed FromFuzzyTimeTest [1 ms]
  Passed FromTimeAgoTest [1 ms]
  Passed FromUnknownTest [9 ms]
  Failed ParseDateTimeGoLangTest [2 ms]
  Error Message:
     Expected: 2023-09-14 07:00:00
  But was:  2024-09-14 07:00:00

  Stack Trace:
    at Jackett.Test.Common.Utils.DateTimeUtilTests.ParseDateTimeGoLangTest () [0x000ec] in <c7f7001b76de4fd387e2046c55048af2>:0 

1)   at Jackett.Test.Common.Utils.DateTimeUtilTests.ParseDateTimeGoLangTest () [0x00000] in <c7f7001b76de4fd387e2046c55048af2>:0 


  Passed UnixTimestampToDateTimeTest [< 1 ms]
  Passed TestJackettVersion [< 1 ms]
  Passed Ctor_EmptyID_ThrowsException [< 1 ms]
  Passed Ctor_NullID_ThrowsException [< 1 ms]
  Passed Ctor_WhitespaceID_ThrowsException [< 1 ms]
  Passed FromFilter_CaseInsensitivePrefixSource [< 1 ms]
  Passed FromFilter_EmptyArgsSource_Null [< 1 ms]
  Passed FromFilter_EmptySource_Null [< 1 ms]
  Passed FromFilter_NoArgsSource_Null [< 1 ms]
  Passed FromFilter_NullSource_Null [< 1 ms]
  Passed FromFilter_SourceWithArgs [< 1 ms]
  Passed FromFilter_WhitespaceSource_Null [< 1 ms]
  Passed FromFilter_WrongSource_Null [< 1 ms]
  Passed Ctor_EmptyFilters_ThrowsException [< 1 ms]
  Passed Ctor_NoFilters_ThrowsException [< 1 ms]
  Passed Ctor_NullFilters_ThrowsException [< 1 ms]
  Passed Ctor_WithDuplicatedPrefixFilter_ThrowsException [1 ms]
  Passed Ctor_WithNullFilter_ThrowsException [< 1 ms]
  Passed SingleSource [1 ms]
  Passed SingleSource_AndOperator [1 ms]
  Passed SingleSource_NotOperator [< 1 ms]
  Passed SingleSource_OperatorPrecedence [< 1 ms]
  Passed SingleSource_OrOperator [< 1 ms]
  Passed CaseInsensitiveSource_CaseInsensitiveFilter [< 1 ms]
  Passed LanguageWithoutRegion [< 1 ms]
  Passed EmptyStatus_ThrowsException [< 1 ms]
  Passed FailedFilter_CaseInsensitiveSource [< 1 ms]
  Passed FailingFilter [< 1 ms]
  Passed HealthyFilter [< 1 ms]
  Passed InvalidStatus_ThrowsException [< 1 ms]
  Passed NullStatus_ThrowsException [< 1 ms]
  Passed PassedFilter_CaseInsensitiveSource [< 1 ms]
  Passed UnknownFilter [< 1 ms]
  Passed UnknownFilter_CaseInsensitiveSource [< 1 ms]
  Passed CaseInsensitiveFilter [< 1 ms]
  Passed ContainsTagId [< 1 ms]
  Passed EmptyStatus_ThrowsException [< 1 ms]
  Passed FailedFilter [< 1 ms]
  Passed FailedFilter_CaseInsensitiveSource [< 1 ms]
  Passed InvalidStatus_ThrowsException [< 1 ms]
  Passed NullStatus_ThrowsException [< 1 ms]
  Passed PassedFilter [< 1 ms]
  Passed PassedFilter_CaseInsensitiveSource [< 1 ms]
  Passed CaseInsensitiveSource_CaseInsensitiveFilter [1 ms]
  Passed PartialType [< 1 ms]
  Passed TestInfoHashToPublicMagnet [1 ms]
  Passed TestMagnetToInfoHash [< 1 ms]
  Passed should_parse_quality_from_title("Chuck.S04E05.HDTV.XviD-LOL",5030) [93 ms]
  Passed should_parse_quality_from_title("Gold.Rush.S04E05.Garnets.or.Gold.REAL.REAL.PROPER.HDTV.x264-W4F",5030) [5 ms]
  Passed should_parse_quality_from_title("Chuck.S03E17.REAL.PROPER.720p.HDTV.x264-ORENJI-RP",5040) [4 ms]
  Passed should_parse_quality_from_title("Covert.Affairs.S05E09.REAL.PROPER.HDTV.x264-KILLERS",5030) [2 ms]
  Passed should_parse_quality_from_title("Mythbusters.S14E01.REAL.PROPER.720p.HDTV.x264-KILLERS",5040) [2 ms]
  Passed should_parse_quality_from_title("Orange.Is.the.New.Black.s02e06.real.proper.720p.webrip.x264-2hd",5040) [2 ms]
  Passed should_parse_quality_from_title("Top.Gear.S21E07.Super.Duper.Real.Proper.HDTV.x264-FTP",5030) [4 ms]
  Passed should_parse_quality_from_title("Top.Gear.S21E07.PROPER.HDTV.x264-RiVER-RP",5030) [2 ms]
  Passed should_parse_quality_from_title("House.S07E11.PROPER.REAL.RERIP.1080p.BluRay.x264-TENEIGHTY",5040) [2 ms]
  Passed should_parse_quality_from_title("The.Blacklist.S02E05",5000) [4 ms]
  Passed should_parse_quality_from_title("The.IT.Crowd.S01.DVD.REMUX.DD2.0.MPEG2-DTG",5030) [2 ms]
  Passed invalid_rss_should_parse_after_removing_invalid_chars [18 ms]
  Passed should_normalize_multiple_spaces(" some  string ","some string") [1 ms]
  Passed should_parse_double_from_string("1.0",1.0d) [1 ms]
  Passed should_parse_double_from_string("1.1",1.1d) [< 1 ms]
  Passed should_parse_double_from_string("1000 grabs",1000.0d) [< 1 ms]
  Passed should_parse_double_from_string("2.222",2.222d) [< 1 ms]
  Passed should_parse_double_from_string("2,222",2.222d) [< 1 ms]
  Passed should_parse_double_from_string("2.222,22",2222.22d) [< 1 ms]
  Passed should_parse_double_from_string("2,222.22",2222.22d) [< 1 ms]
  Passed should_parse_double_from_string("2 222",2222.0d) [< 1 ms]
  Passed should_parse_double_from_string("2,22",2.22d) [< 1 ms]
  Passed should_parse_full_imdb_id_from_string("tt0183790","tt0183790") [< 1 ms]
  Passed should_parse_full_imdb_id_from_string("0183790","tt0183790") [< 1 ms]
  Passed should_parse_full_imdb_id_from_string("183790","tt0183790") [< 1 ms]
  Passed should_parse_full_imdb_id_from_string("tt10001870","tt10001870") [< 1 ms]
  Passed should_parse_full_imdb_id_from_string("10001870","tt10001870") [< 1 ms]
  Passed should_parse_full_imdb_id_from_string("tt",null) [< 1 ms]
  Passed should_parse_full_imdb_id_from_string("tt0",null) [< 1 ms]
  Passed should_parse_full_imdb_id_from_string("abc",null) [< 1 ms]
  Passed should_parse_full_imdb_id_from_string("abc0",null) [< 1 ms]
  Passed should_parse_full_imdb_id_from_string("0",null) [< 1 ms]
  Passed should_parse_full_imdb_id_from_string("",null) [< 1 ms]
  Passed should_parse_full_imdb_id_from_string(null,null) [< 1 ms]
  Passed should_parse_int_from_string("1",1) [1 ms]
  Passed should_parse_int_from_string("11",11) [< 1 ms]
  Passed should_parse_int_from_string("1000 grabs",1000) [< 1 ms]
  Passed should_parse_int_from_string("2.222",2222) [< 1 ms]
  Passed should_parse_int_from_string("2,222",2222) [< 1 ms]
  Passed should_parse_int_from_string("2 222",2222) [< 1 ms]
  Passed should_parse_int_from_string("2,22",222) [< 1 ms]
  Passed should_parse_long_from_string(null,null) [1 ms]
  Passed should_parse_long_from_string("",null) [< 1 ms]
  Passed should_parse_long_from_string("1",1) [< 1 ms]
  Passed should_parse_long_from_string("1000 grabs",1000) [2 ms]
  Passed should_parse_long_from_string("asdf123asdf",123) [< 1 ms]
  Passed should_parse_long_from_string("asdf123asdf456asdf",123) [< 1 ms]
  Passed should_parse_size("1023.4 KB",1047961) [1 ms]
  Passed should_parse_size("1023.4 MB",1073112704) [< 1 ms]
  Passed should_parse_size("1,023.4 MB",1073112704) [< 1 ms]
  Passed should_parse_size("1.023,4 MB",1073112704) [< 1 ms]
  Passed should_parse_size("1 023,4 MB",1073112704) [< 1 ms]
  Passed should_parse_size("1.023.4 MB",1073112704) [< 1 ms]
  Passed should_parse_size("1023.4 GB",1098867408896L) [< 1 ms]
  Passed should_parse_size("1023.4 TB",1125240226709504L) [< 1 ms]
  Passed ResureRedirectIsFullyQualified_makes_redicts_fully_qualified [3 ms]
  Passed FindSubstringsBetween_NestedEntries_Succeeds [4 ms]
  Passed FindSubstringsBetween_ValidEntries_Succeeds [< 1 ms]
  Passed GetQueryStringTests [1 ms]
  Passed ToEnumerableTest [1 ms]
  Passed should_combine_uri("abc://host.com:8080/root/file.xml","relative/path","abc://host.com:8080/root/relative/path") [< 1 ms]
  Passed should_combine_uri("abc://host.com:8080/root/file.xml","/relative/path","abc://host.com:8080/relative/path") [< 1 ms]
  Passed should_combine_uri("abc://host.com:8080/root/file.xml?query=1#fragment","relative/path","abc://host.com:8080/root/relative/path") [< 1 ms]
  Passed should_combine_uri("abc://host.com:8080/root/file.xml?query=1#fragment","/relative/path","abc://host.com:8080/relative/path") [< 1 ms]
  Passed should_combine_uri("abc://host.com:8080/root/api","relative/path","abc://host.com:8080/root/relative/path") [< 1 ms]
  Passed should_combine_uri("abc://host.com:8080/root/api","/relative/path","abc://host.com:8080/relative/path") [< 1 ms]
  Passed should_combine_uri("abc://host.com:8080/root/api/","relative/path","abc://host.com:8080/root/api/relative/path") [< 1 ms]
  Passed should_combine_uri("abc://host.com:8080/root/api/","/relative/path","abc://host.com:8080/relative/path") [< 1 ms]
  Passed should_combine_uri("abc://host.com:8080/root/api/","//otherhost.com/path","abc://otherhost.com/path") [< 1 ms]
  Passed should_combine_uri("abc://host.com:8080/root/api/","abc://otherhost.com/api/path","abc://otherhost.com/api/path") [< 1 ms]
  Passed should_parse("abc://my_host.com:8080/root/api/") [< 1 ms]
  Passed should_parse("abc://my_host.com:8080//root/api/") [< 1 ms]
  Passed should_parse("abc://my_host.com:8080/root//api/") [< 1 ms]
NUnit Adapter 4.5.0.0: Test execution complete
  Passed should_parse("abc://[::1]:8080/root//api/") [2 ms]
  Passed Should_be_able_to_encrypt_and_decrypt [61 ms]
  Passed Default_data_folder_is_correct [3 ms]
  Passed should_clean_message("WebClient(HttpWebClient2).GetResultAsync(Method: POST Url: https://some-site.org/takelogin.php PostData: {username=mySecret, password=mySecret} RawBody: )") [2 ms]
  Passed should_clean_message("WebClient(HttpWebClient2).GetResultAsync(Method: GET Url: https://www.sharewood.tv/api/2b51db35e1910123321025a12b9933d2/last-torrents?)") [< 1 ms]

Test Run Failed.
Total tests: 239
     Passed: 237
     Failed: 2
 Total time: 3.1219 Seconds
error: builder for '/nix/store/y4sw2a0kgk7c3jp41iy6l6qh5b9d1gx8-jackett-0.22.1109.drv' failed due to signal 11 (Segmentation fault);
       last 25 log lines:
       >   Passed should_combine_uri("abc://host.com:8080/root/file.xml","relative/path","abc://host.com:8080/root/relative/path") [< 1 ms]
       >   Passed should_combine_uri("abc://host.com:8080/root/file.xml","/relative/path","abc://host.com:8080/relative/path") [< 1 ms]
       >   Passed should_combine_uri("abc://host.com:8080/root/file.xml?query=1#fragment","relative/path","abc://host.com:8080/root/relative/path") [< 1 ms]
       >   Passed should_combine_uri("abc://host.com:8080/root/file.xml?query=1#fragment","/relative/path","abc://host.com:8080/relative/path") [< 1 ms]
       >   Passed should_combine_uri("abc://host.com:8080/root/api","relative/path","abc://host.com:8080/root/relative/path") [< 1 ms]
       >   Passed should_combine_uri("abc://host.com:8080/root/api","/relative/path","abc://host.com:8080/relative/path") [< 1 ms]
       >   Passed should_combine_uri("abc://host.com:8080/root/api/","relative/path","abc://host.com:8080/root/api/relative/path") [< 1 ms]
       >   Passed should_combine_uri("abc://host.com:8080/root/api/","/relative/path","abc://host.com:8080/relative/path") [< 1 ms]
       >   Passed should_combine_uri("abc://host.com:8080/root/api/","//otherhost.com/path","abc://otherhost.com/path") [< 1 ms]
       >   Passed should_combine_uri("abc://host.com:8080/root/api/","abc://otherhost.com/api/path","abc://otherhost.com/api/path") [< 1 ms]
       >   Passed should_parse("abc://my_host.com:8080/root/api/") [< 1 ms]
       >   Passed should_parse("abc://my_host.com:8080//root/api/") [< 1 ms]
       >   Passed should_parse("abc://my_host.com:8080/root//api/") [< 1 ms]
       > NUnit Adapter 4.5.0.0: Test execution complete
       >   Passed should_parse("abc://[::1]:8080/root//api/") [2 ms]
       >   Passed Should_be_able_to_encrypt_and_decrypt [61 ms]
       >   Passed Default_data_folder_is_correct [3 ms]
       >   Passed should_clean_message("WebClient(HttpWebClient2).GetResultAsync(Method: POST Url: https://some-site.org/takelogin.php PostData: {username=mySecret, password=mySecret} RawBody: )") [2 ms]
       >   Passed should_clean_message("WebClient(HttpWebClient2).GetResultAsync(Method: GET Url: https://www.sharewood.tv/api/2b51db35e1910123321025a12b9933d2/last-torrents?)") [< 1 ms]
       >
       > Test Run Failed.
       > Total tests: 239
       >      Passed: 237
       >      Failed: 2
       >  Total time: 3.1219 Seconds
```
## Additional context

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.7-xanmod1, NixOS, 25.05 (Warbler), 25.05beta733374.8f3e1f807051`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"home-manager, nixos, nur"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

## Notify maintainers

@purcell @edwtjo @nyanloutre

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/371837
