From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nesting: init at 0.3.0
Date: Fri, 30 Aug 2024 03:17:45 +0000
Message-ID: <338281.c2319858643@nixpkgs.nixlore.dev>
In-Reply-To: <338281@nixpkgs.nixlore.dev>
References: <338281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338281#issuecomment-2319858643
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some of these symbols seem to require Xcode 13. In particular, a quick search for `NS_SWIFT_DISABLE_ASYNC` surfaces the Xcode 13 release notes.

https://developer.apple.com/documentation/xcode-release-notes/xcode-13-release-notes#New-Features

> To support the new Swift concurrency model, clang can now warn if you call a completion handler more than once or if an execution path doesn’t have a completion handler call. To turn on the new warning, in your project’s Build Settings in the Apple Clang - Warnings - All languages section, select Yes from the Completion Handler Misuse pop-up menu; alternatively, when invoking clang from the command line, pass the -Wcompletion-handler flag. You can suppress the warning for a method by adding the `NS_SWIFT_DISABLE_ASYNC` attribute to the method, which also suppresses the translation of this method into an async method in Swift. (10708075)

Likewise a quick search for `NS_SWIFT_ASYNC_NAME` points to a Swift 6 concurrency migration guide.

https://www.swift.org/migration/documentation/swift-6-concurrency-migration-guide/incrementaladoption#CObjective-C

> When working with a project that can import Foundation, the following annotation macros are available in `NSObjCRuntime.h`:
>
> ```objective-c
> NS_SWIFT_SENDABLE
> NS_SWIFT_NONSENDABLE
> NS_SWIFT_NONISOLATED
> NS_SWIFT_UI_ACTOR
> NS_SWIFT_SENDING
> 
> 
> NS_SWIFT_DISABLE_ASYNC
> NS_SWIFT_ASYNC(COMPLETION_BLOCK_INDEX)
> NS_REFINED_FOR_SWIFT_ASYNC(COMPLETION_BLOCK_INDEX)
> NS_SWIFT_ASYNC_NAME
> NS_SWIFT_ASYNC_NOTHROW
> NS_SWIFT_UNAVAILABLE_FROM_ASYNC(msg)
> ```

For `apple_sdk_12_3`, `Virtualization` already depends on `Foundation` so this seems to also point towards requiring a newer Xcode version.
