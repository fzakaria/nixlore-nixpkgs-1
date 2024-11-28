From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stats: build from source
Date: Thu, 28 Nov 2024 23:01:58 +0000
Message-ID: <333546.c2506837680@nixpkgs.nixlore.dev>
In-Reply-To: <333546@nixpkgs.nixlore.dev>
References: <333546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333546#issuecomment-2506837680
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @emilazy, sorry for the late response! I downloaded Xcode 14.3 _(This one comes with Swift 5.8, if I'm correct)_ and tried running it, but I got an error:
```
In order to use “Xcode.app”, you need to update to the latest version.

The version of Xcode installed on this Mac is not compatible with macOS Sequoia. Download the latest version for free from the App Store.
```
I found this workaround, https://stackoverflow.com/a/78996420

This worked until I tried to open the project with Xcode when I got this error:
```console
2024-11-29 00:55:22.805 Xcode[70940:814742] ApplePersistence=NO
2024-11-29 00:55:23.807 Xcode[70940:814742] Regex scanner "(null)" shouldn't have a Tokenizer. Ignoring it.
2024-11-29 00:55:24.158 Xcode[70940:814742] DVTCoreDeviceEnabledState: DVTCoreDeviceEnabledState_Disabled set via user default (DVTEnableCoreDevice=disabled)
objc[70940]: Class _EntryGenericToGL is implemented in both /Applications/Xcode.app/Contents/SharedFrameworks/GPUToolsServices.framework/Versions/A/GPUToolsServices (0x14aa5d770) and /Applications/Xcode.app/Contents/PlugIns/GPUDebugger.ideplugin/Contents/Frameworks/GPUToolsAdvancedUI.framework/Versions/A/GPUToolsAdvancedUI (0x14928d1f0). One of the two will be used. Which one is undefined.
objc[70940]: Class _EntryGLToGeneric is implemented in both /Applications/Xcode.app/Contents/SharedFrameworks/GPUToolsServices.framework/Versions/A/GPUToolsServices (0x14aa5d7c0) and /Applications/Xcode.app/Contents/PlugIns/GPUDebugger.ideplugin/Contents/Frameworks/GPUToolsAdvancedUI.framework/Versions/A/GPUToolsAdvancedUI (0x14928d240). One of the two will be used. Which one is undefined.
objc[70940]: Class DYPixelFormatConverter is implemented in both /Applications/Xcode.app/Contents/SharedFrameworks/GPUToolsServices.framework/Versions/A/GPUToolsServices (0x14aa5d810) and /Applications/Xcode.app/Contents/PlugIns/GPUDebugger.ideplugin/Contents/Frameworks/GPUToolsAdvancedUI.framework/Versions/A/GPUToolsAdvancedUI (0x14928d290). One of the two will be used. Which one is undefined.
objc[70940]: Class ASVError is implemented in both /Applications/Xcode.app/Contents/SharedFrameworks/GPUToolsCore.framework/Versions/A/GPUToolsCore (0x13c180f90) and /Applications/Xcode.app/Contents/PlugIns/GPUDebugger.ideplugin/Contents/Frameworks/GPUToolsASVC.framework/Versions/A/GPUToolsASVC (0x139f9c320). One of the two will be used. Which one is undefined.
objc[70940]: Class DYGPUDerivedEncoderCounterInfo is implemented in both /Applications/Xcode.app/Contents/SharedFrameworks/GPUToolsShaderProfiler.framework/Versions/A/GPUToolsShaderProfiler (0x13c437e08) and /Applications/Xcode.app/Contents/PlugIns/GPUDebugger.ideplugin/Contents/Frameworks/GTShaderProfiler.framework/Versions/A/GTShaderProfiler (0x14a778338). One of the two will be used. Which one is undefined.
objc[70940]: Class DYGPUTimelineInfo is implemented in both /Applications/Xcode.app/Contents/SharedFrameworks/GPUToolsShaderProfiler.framework/Versions/A/GPUToolsShaderProfiler (0x13c437e58) and /Applications/Xcode.app/Contents/PlugIns/GPUDebugger.ideplugin/Contents/Frameworks/GTShaderProfiler.framework/Versions/A/GTShaderProfiler (0x14a778388). One of the two will be used. Which one is undefined.
objc[70940]: Class DYTimelineCounterGroup is implemented in both /Applications/Xcode.app/Contents/SharedFrameworks/GPUToolsShaderProfiler.framework/Versions/A/GPUToolsShaderProfiler (0x13c437ea8) and /Applications/Xcode.app/Contents/PlugIns/GPUDebugger.ideplugin/Contents/Frameworks/GTShaderProfiler.framework/Versions/A/GTShaderProfiler (0x14a7783d8). One of the two will be used. Which one is undefined.
objc[70940]: Class DYWorkloadGPUTimelineInfo is implemented in both /Applications/Xcode.app/Contents/SharedFrameworks/GPUToolsShaderProfiler.framework/Versions/A/GPUToolsShaderProfiler (0x13c437ef8) and /Applications/Xcode.app/Contents/PlugIns/GPUDebugger.ideplugin/Contents/Frameworks/GTShaderProfiler.framework/Versions/A/GTShaderProfiler (0x14a778428). One of the two will be used. Which one is undefined.
objc[70940]: Class GRCPerFrameDataClass is implemented in both /Applications/Xcode.app/Contents/SharedFrameworks/MTLToolsShaderProfiler.framework/Versions/A/MTLToolsShaderProfiler (0x13c4d57f0) and /Applications/Xcode.app/Contents/PlugIns/GPUDebugger.ideplugin/Contents/Frameworks/GTShaderProfiler.framework/Versions/A/GTShaderProfiler (0x14a778838). One of the two will be used. Which one is undefined.
objc[70940]: Class DYShaderAnalyzerNextGPU is implemented in both /Applications/Xcode.app/Contents/SharedFrameworks/MTLToolsShaderProfiler.framework/Versions/A/MTLToolsShaderProfiler (0x13c4d57a0) and /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/Library/GPUTools/PlugIns/GLToolsShaderProfilerMobileSupport.gtplugin/Contents/MacOS/GLToolsShaderProfilerMobileSupport (0x14c5e8600). One of the two will be used. Which one is undefined.
2024-11-29 00:55:27.531 Xcode[70940:814742] +[IMKClient subclass]: chose IMKClient_Legacy
2024-11-29 00:55:27.531 Xcode[70940:814742] +[IMKInputSession subclass]: chose IMKInputSession_Legacy
2024-11-29 00:55:29.076 Xcode[70940:814742] The class 'NSOpenPanel' overrides the method identifier.  This method is implemented by class 'NSWindow'
2024-11-29 00:55:36.941 Xcode[70940:814742] [MT] DVTAssertions: Warning in /System/Volumes/Data/SWE/Apps/DT/BuildRoots/BuildRoot7/ActiveBuildRoot/Library/Caches/com.apple.xbs/Sources/DVTFrameworks/DVTFrameworks-21779/DVTFoundation/FoundationClassCategories/DVTNSKeyValueObserving.swift:95
Details:  The block will not be called before the observed object is already invalid. This is because we are observing the 'valid' key without passing NSKeyValueObservingOptionPrior. When -invalidate is called it will call the block from -didChangeValueForKey: which is at the end of -invalidate. The solution is to pass the NSKeyValueObservingOptionPrior option when creating the token. self: <IDEWorkspace:0x161362700 path:'/Users/DontEatOreo/stats/Stats.xcodeproj/project.xcworkspace'>
Function: _dvt_warnIfKeyPathIsValidWithoutPrior(_:options:)
Thread:   <_NSMainThread: 0x60000135b680>{number = 1, name = main}
Please file a bug at https://feedbackassistant.apple.com with this warning message and any useful information you can provide.
*** Terminating app due to uncaught exception 'NSInvalidArgumentException', reason: '-[IDEVariablesViewPopUpButtonCell _autolayout_cellSize]: unrecognized selector sent to instance 0x1613d8080'
*** First throw call stack:
(
	0   CoreFoundation                      0x0000000184c70ec0 __exceptionPreprocess + 176
	1   DVTFoundation                       0x0000000105e7bd84 DVTFailureHintExceptionPreprocessor + 392
	2   libobjc.A.dylib                     0x0000000184756cd8 objc_exception_throw + 88
	3   CoreFoundation                      0x0000000184d265a4 -[NSObject(NSObject) __retain_OA] + 0
	4   CoreFoundation                      0x0000000184bdd140 ___forwarding___ + 1568
	5   CoreFoundation                      0x0000000184bdca60 _CF_forwarding_prep_0 + 96
	6   IDEKit                              0x00000001094baaf4 -[IDEVariablesViewPopUpButtonCell cellSize] + 64
	7   IDEKit                              0x00000001094b5a18 -[IDEVariablesView _updateScopePopUpTitle] + 440
	8   IDEKit                              0x00000001094b3ea4 -[IDEVariablesView setContentProvider:] + 496
	9   IDEKit                              0x000000010951d6d8 -[IDEDefaultDebugArea viewDidInstall] + 292
	10  DVTViewControllerKit                0x0000000104977e24 -[DVTViewController _viewDidInstall] + 224
	11  DVTViewControllerKit                0x00000001049787a8 -[_DVTViewController_ViewLifecycleInterpositions viewDidMoveToWindow] + 40
	12  AppKit                              0x0000000188754a5c -[NSView _setWindow:] + 1800
	13  AppKit                              0x00000001891d0a3c __21-[NSView _setWindow:]_block_invoke.146 + 268
	14  CoreAutoLayout                      0x000000018dd33550 -[NSISEngine withBehaviors:performModifications:] + 88
	15  AppKit                              0x00000001894ae748 -[NSView(NSConstraintBasedLayoutInternal) _withAutomaticEngineOptimizationDisabled:] + 48
	16  AppKit                              0x0000000188754a54 -[NSView _setWindow:] + 1792
	17  AppKit                              0x000000018875b6c8 -[NSView addSubview:] + 212
	18  AppKit                              0x000000018887c014 -[NSView setSubviews:] + 448
	19  DVTUserInterfaceKit                 0x00000001078e09c0 -[DVTBorderedView setContentView:] + 164
	20  IDEKit                              0x00000001094d944c -[IDEDebugAreaBorderedView setContentView:] + 108
	21  IDEKit                              0x00000001094d93d8 __57-[IDEDebugAreaBorderedView _restoreContentViewToSubviews]_block_invoke + 28
	22  DVTFoundation                       0x0000000105db3be0 DVTInvokePreventingRecursion + 44
	23  IDEKit                              0x00000001094d93b0 -[IDEDebugAreaBorderedView _restoreContentViewToSubviews] + 84
	24  IDEKit                              0x00000001094d94bc -[IDEDebugAreaBorderedView ensureContentViewIsInHierarchyDuringBlock:] + 84
	25  IDEKit                              0x00000001094e0b74 -[IDEEditorArea revertState] + 104
	26  IDEKit                              0x00000001094dc864 __31-[IDEEditorArea viewDidInstall]_block_invoke + 340
	27  DVTFoundation                       0x0000000105e83af0 -[DVTObservingBlockToken observeValueForKeyPath:ofObject:change:context:] + 220
	28  Foundation                          0x0000000185d91f1c NSKeyValueNotifyObserver + 252
	29  Foundation                          0x0000000185e3ed34 NSKeyValueDidChange + 388
	30  Foundation                          0x0000000185d850b8 -[NSObject(NSKeyValueObservingPrivate) _changeValueForKeys:count:maybeOldValuesDict:maybeNewValuesDict:usingBlock:] + 736
	31  Foundation                          0x0000000185dada10 -[NSObject(NSKeyValueObservingPrivate) _changeValueForKey:key:key:usingBlock:] + 64
	32  Foundation                          0x0000000185e6cd14 _NSSetBoolValueAndNotify + 408
	33  IDEFoundation                       0x000000010abb54e8 __81-[IDEWorkspace _finishLoadingAsynchronously:shouldUpgradeFromSimpleFilesFocused:]_block_invoke + 240
	34  IDEFoundation                       0x000000010abb56b0 __81-[IDEWorkspace _finishLoadingAsynchronously:shouldUpgradeFromSimpleFilesFocused:]_block_invoke.142 + 84
	35  Foundation                          0x0000000185d9eab0 __NSBLOCKOPERATION_IS_CALLING_OUT_TO_A_BLOCK__ + 24
	36  Foundation                          0x0000000185d9e970 -[NSBlockOperation main] + 104
	37  Foundation                          0x0000000185d9e900 __NSOPERATION_IS_INVOKING_MAIN__ + 16
	38  Foundation                          0x0000000185d9dc60 -[NSOperation start] + 648
	39  Foundation                          0x0000000185d9d9d0 __NSOPERATIONQUEUE_IS_STARTING_AN_OPERATION__ + 16
	40  Foundation                          0x0000000185d9d8c0 __NSOQSchedule_f + 172
	41  libdispatch.dylib                   0x0000000184973870 _dispatch_block_async_invoke2 + 148
	42  libdispatch.dylib                   0x0000000184964658 _dispatch_client_callout + 20
	43  libdispatch.dylib                   0x0000000184972f68 _dispatch_main_queue_drain + 980
	44  libdispatch.dylib                   0x0000000184972b84 _dispatch_main_queue_callback_4CF + 44
	45  CoreFoundation                      0x0000000184c3d680 __CFRUNLOOP_IS_SERVICING_THE_MAIN_DISPATCH_QUEUE__ + 16
	46  CoreFoundation                      0x0000000184bfd17c __CFRunLoopRun + 1996
	47  CoreFoundation                      0x0000000184bfc334 CFRunLoopRunSpecific + 572
	48  HIToolbox                           0x00000001900340cc RunCurrentEventLoopInMode + 292
	49  HIToolbox                           0x0000000190039ebc ReceiveNextEventCommon + 636
	50  HIToolbox                           0x000000019003a020 _BlockUntilNextEventMatchingListInModeWithFilter + 76
	51  AppKit                              0x000000018873fa70 _DPSNextEvent + 660
	52  AppKit                              0x00000001890657b8 -[NSApplication(NSEventRouting) _nextEventMatchingEventMask:untilDate:inMode:dequeue:] + 688
	53  DVTKit                              0x0000000104e24ac8 -[DVTApplication nextEventMatchingMask:untilDate:inMode:dequeue:] + 300
	54  AppKit                              0x0000000188732b7c -[NSApplication run] + 480
	55  DVTKit                              0x0000000104e23cd0 -[DVTApplication run] + 60
	56  AppKit                              0x000000018870944c NSApplicationMain + 888
	57  dyld                                0x0000000184794274 start + 2840
)
2024-11-29 00:55:36.982 Xcode[70940:814742] [MT] DVTAssertions: UNCAUGHT EXCEPTION (NSInvalidArgumentException): -[IDEVariablesViewPopUpButtonCell _autolayout_cellSize]: unrecognized selector sent to instance 0x1613d8080
UserInfo: (null)
Open FDs: 47/7168
Hints: 
2024-11-29 00:55:37.075 Xcode[70940:814742] [MT] DVTAssertions: 
Backtrace:
  0   __exceptionPreprocess (in CoreFoundation)
  1   DVTFailureHintExceptionPreprocessor (in DVTFoundation)
  2   objc_exception_throw (in libobjc.A.dylib)
  3   -[NSObject(NSObject) __retain_OA] (in CoreFoundation)
  4   ___forwarding___ (in CoreFoundation)
  5   _CF_forwarding_prep_0 (in CoreFoundation)
  6   -[IDEVariablesViewPopUpButtonCell cellSize] (in IDEKit)
  7   -[IDEVariablesView _updateScopePopUpTitle] (in IDEKit)
  8   -[IDEVariablesView setContentProvider:] (in IDEKit)
  9   -[IDEDefaultDebugArea viewDidInstall] (in IDEKit)
 10   -[DVTViewController _viewDidInstall] (in DVTViewControllerKit)
 11   -[_DVTViewController_ViewLifecycleInterpositions viewDidMoveToWindow] (in DVTViewControllerKit)
 12   -[NSView _setWindow:] (in AppKit)
 13   __21-[NSView _setWindow:]_block_invoke.146 (in AppKit)
 14   -[NSISEngine withBehaviors:performModifications:] (in CoreAutoLayout)
 15   -[NSView(NSConstraintBasedLayoutInternal) _withAutomaticEngineOptimizationDisabled:] (in AppKit)
 16   -[NSView _setWindow:] (in AppKit)
 17   -[NSView addSubview:] (in AppKit)
 18   -[NSView setSubviews:] (in AppKit)
 19   -[DVTBorderedView setContentView:] (in DVTUserInterfaceKit)
 20   -[IDEDebugAreaBorderedView setContentView:] (in IDEKit)
 21   __57-[IDEDebugAreaBorderedView _restoreContentViewToSubviews]_block_invoke (in IDEKit)
 22   DVTInvokePreventingRecursion (in DVTFoundation)
 23   -[IDEDebugAreaBorderedView _restoreContentViewToSubviews] (in IDEKit)
 24   -[IDEDebugAreaBorderedView ensureContentViewIsInHierarchyDuringBlock:] (in IDEKit)
 25   -[IDEEditorArea revertState] (in IDEKit)
 26   __31-[IDEEditorArea viewDidInstall]_block_invoke (in IDEKit)
 27   -[DVTObservingBlockToken observeValueForKeyPath:ofObject:change:context:] (in DVTFoundation)
 28   NSKeyValueNotifyObserver (in Foundation)
 29   NSKeyValueDidChange (in Foundation)
 30   -[NSObject(NSKeyValueObservingPrivate) _changeValueForKeys:count:maybeOldValuesDict:maybeNewValuesDict:usingBlock:] (in Foundation)
 31   -[NSObject(NSKeyValueObservingPrivate) _changeValueForKey:key:key:usingBlock:] (in Foundation)
 32   _NSSetBoolValueAndNotify (in Foundation)
 33   __81-[IDEWorkspace _finishLoadingAsynchronously:shouldUpgradeFromSimpleFilesFocused:]_block_invoke (in IDEFoundation)
 34   __81-[IDEWorkspace _finishLoadingAsynchronously:shouldUpgradeFromSimpleFilesFocused:]_block_invoke.142 (in IDEFoundation)
 35   __NSBLOCKOPERATION_IS_CALLING_OUT_TO_A_BLOCK__ (in Foundation)
 36   -[NSBlockOperation main] (in Foundation)
 37   __NSOPERATION_IS_INVOKING_MAIN__ (in Foundation)
 38   -[NSOperation start] (in Foundation)
 39   __NSOPERATIONQUEUE_IS_STARTING_AN_OPERATION__ (in Foundation)
 40   __NSOQSchedule_f (in Foundation)
 41   _dispatch_block_async_invoke2 (in libdispatch.dylib)
 42   _dispatch_client_callout (in libdispatch.dylib)
 43   _dispatch_main_queue_drain (in libdispatch.dylib)
 44   _dispatch_main_queue_callback_4CF (in libdispatch.dylib)
 45   __CFRUNLOOP_IS_SERVICING_THE_MAIN_DISPATCH_QUEUE__ (in CoreFoundation)
 46   __CFRunLoopRun (in CoreFoundation)
 47   CFRunLoopRunSpecific (in CoreFoundation)
 48   RunCurrentEventLoopInMode (in HIToolbox)
 49   ReceiveNextEventCommon (in HIToolbox)
 50   _BlockUntilNextEventMatchingListInModeWithFilter (in HIToolbox)
 51   _DPSNextEvent (in AppKit)
 52   -[NSApplication(NSEventRouting) _nextEventMatchingEventMask:untilDate:inMode:dequeue:] (in AppKit)
 53   -[DVTApplication nextEventMatchingMask:untilDate:inMode:dequeue:] (in DVTKit)
 54   -[NSApplication run] (in AppKit)
 55   -[DVTApplication run] (in DVTKit)
 56   NSApplicationMain (in AppKit)
 57   start (in dyld)
[1]    70940 abort      /Applications/Xcode.app/Contents/MacOS/Xcode
```
So it seems that I can't really test compiling with older Xcode on my end...
