From: "Sohalt" <Sohalt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] babashka: 1.3.186 -> 1.3.188, buildGraalNativeImage: remove NATIVE_IMAGE_DEPRECATED_BUILDER_SANITATION
Date: Mon, 22 Jan 2024 15:18:53 +0000
Message-ID: <282901.c1904225759@nixpkgs.nixlore.dev>
In-Reply-To: <282901@nixpkgs.nixlore.dev>
References: <282901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282901#issuecomment-1904225759
X-GitHub-Login: Sohalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> BTW, why is babashka failing now that they're explicitly passing the environment variables to the builder? Does the builder fail when we set NATIVE_IMAGE_DEPRECATED_BUILDER_SANITATION and use the -E flag? Can you post the error that we get?

Yes, babashka is failing now, since `NATIVE_IMAGE_DEPRECATED_BUILDER_SANITATION` is incompatible with the `-E` flag, which is the whole reason I started this PR:
```
Running phase: buildPhase
Apply jar:file:///nix/store/xk91l27wxfh9bb16r5wkq2cvgd7qdvwf-babashka-1.3.188-standalone.jar!/META-INF/native-image/clj-commons/clj-yaml/native-image.properties
Apply jar:file:///nix/store/xk91l27wxfh9bb16r5wkq2cvgd7qdvwf-babashka-1.3.188-standalone.jar!/META-INF/native-image/http-kit/http-kit/native-image.properties
Apply jar:file:///nix/store/xk91l27wxfh9bb16r5wkq2cvgd7qdvwf-babashka-1.3.188-standalone.jar!/META-INF/native-image/babashka/babashka/native-image.properties
Warning: Ignoring server-mode native-image argument --no-server.
Apply jar:file:///nix/store/xk91l27wxfh9bb16r5wkq2cvgd7qdvwf-babashka-1.3.188-standalone.jar!/META-INF/native-image/babashka/babashka/reflect-config.json
Warning: The option '-H:+JNI' is experimental and must be enabled via '-H:+UnlockExperimentalVMOptions' in the future.
Warning: The option '-H:ServiceLoaderFeatureExcludeServices=javax.sound.sampled.spi.AudioFileWriter' is experimental and must be enabled via '-H:+UnlockExperime>
Warning: The option '-H:ServiceLoaderFeatureExcludeServices=java.nio.charset.spi.CharsetProvider' is experimental and must be enabled via '-H:+UnlockExperimenta>
Warning: The option '-H:IncludeResources=SCI_VERSION' is experimental and must be enabled via '-H:+UnlockExperimentalVMOptions' in the future.
Warning: The option '-H:ServiceLoaderFeatureExcludeServices=javax.sound.midi.spi.MidiDeviceProvider' is experimental and must be enabled via '-H:+UnlockExperime>
Warning: The option '-H:ServiceLoaderFeatureExcludeServices=javax.sound.midi.spi.SoundbankReader' is experimental and must be enabled via '-H:+UnlockExperimenta>
Warning: The option '-H:Name=bb' is experimental and must be enabled via '-H:+UnlockExperimentalVMOptions' in the future.
Warning: The option '-H:IncludeResources=META-INF/babashka/.*' is experimental and must be enabled via '-H:+UnlockExperimentalVMOptions' in the future.
Warning: The option '-H:ServiceLoaderFeatureExcludeServices=javax.sound.midi.spi.MidiFileWriter' is experimental and must be enabled via '-H:+UnlockExperimental>
Warning: The option '-H:ServiceLoaderFeatureExcludeServices=java.net.ContentHandlerFactory' is experimental and must be enabled via '-H:+UnlockExperimentalVMOpt>
Warning: The option '-H:IncludeResources=BABASHKA_VERSION' is experimental and must be enabled via '-H:+UnlockExperimentalVMOptions' in the future.
Warning: The option '-H:ServiceLoaderFeatureExcludeServices=javax.sound.midi.spi.MidiFileReader' is experimental and must be enabled via '-H:+UnlockExperimental>
Warning: The option '-H:IncludeResources=src/babashka/.*' is experimental and must be enabled via '-H:+UnlockExperimentalVMOptions' in the future.
Warning: The option '-H:ServiceLoaderFeatureExcludeServices=javax.sound.sampled.spi.AudioFileReader' is experimental and must be enabled via '-H:+UnlockExperime>
Warning: The option '-H:ServiceLoaderFeatureExcludeServices=javax.sound.sampled.spi.FormatConversionProvider' is experimental and must be enabled via '-H:+Unloc>
Warning: The option '-H:Log=registerResource:3' is experimental and must be enabled via '-H:+UnlockExperimentalVMOptions' in the future.
Warning: The option '-H:ServiceLoaderFeatureExcludeServices=javax.sound.sampled.spi.MixerProvider' is experimental and must be enabled via '-H:+UnlockExperiment>
Warning: Please re-evaluate whether any experimental option is required, and either remove or unlock it. The build output lists all active experimental options,>
Apply jar:file:///nix/store/r3nnadqvkaxw2m4787gmmr72ydmwfqh2-graalvm-ce-21.0.1/lib/svm/library-support.jar!/META-INF/native-image/com.oracle.svm/thirdparty/nati>
Apply jar:file:///nix/store/r3nnadqvkaxw2m4787gmmr72ydmwfqh2-graalvm-ce-21.0.1/lib/svm/library-support.jar!/META-INF/native-image/com.oracle.svm/polyglot/native>
Error: Option -E<env-var-key>[=<env-var-value>] is not compatible with environment variable NATIVE_IMAGE_DEPRECATED_BUILDER_SANITATION=true.
com.oracle.svm.driver.NativeImage$NativeImageError: Option -E<env-var-key>[=<env-var-value>] is not compatible with environment variable NATIVE_IMAGE_DEPRECATED>
        at org.graalvm.nativeimage.driver/com.oracle.svm.driver.NativeImage.showError(NativeImage.java:2328)
        at org.graalvm.nativeimage.driver/com.oracle.svm.driver.NativeImage.buildImage(NativeImage.java:1666)
        at org.graalvm.nativeimage.driver/com.oracle.svm.driver.NativeImage.completeImageBuild(NativeImage.java:1290)
        at org.graalvm.nativeimage.driver/com.oracle.svm.driver.NativeImage.build(NativeImage.java:1913)
        at org.graalvm.nativeimage.driver/com.oracle.svm.driver.NativeImage.performBuild(NativeImage.java:1878)
        at org.graalvm.nativeimage.driver/com.oracle.svm.driver.NativeImage.main(NativeImage.java:1852)
        at java.base@21.0.1/java.lang.invoke.LambdaForm$DMH/sa346b79c.invokeStaticInit(LambdaForm$DMH)
```
I could probably do something like `overrideArgs` to just disable `NATIVE_IMAGE_DEPRECATED_BUILDER_SANITATION` in buildNativeImage used for babashka, but that also seems very hacky.
