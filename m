From: "airone01" <airone01@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openjdk8: build from source
Date: Sat, 12 Dec 2026 14:56:33 +0000
Message-ID: <601386.patch.feb54d4d103b@nixpkgs.nixlore.dev>
In-Reply-To: <601386@nixpkgs.nixlore.dev>
References: <601386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601386/commits/feb54d4d103b62b97da268037be308c1831edd5a
X-GitHub-Login: airone01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0001-ant-fix-JamVM-build-freeze.patch     |  26 ++
 .../bootstrap/1-base/0001-ecj-sources.patch   | 339 +++++++++++++++
 .../1-base/0001-jamvm-fix-off-by-one.patch    |  25 ++
 .../1-base/0002-ant-disable-testing.patch     |  25 ++
 .../bootstrap/1-base/0002-ecj-manifest.patch  |  21 +
 .../bootstrap/1-base/ant-bootstrap.nix        |  69 +++
 .../bootstrap/1-base/classpath-bootstrap.nix  |  54 +++
 .../bootstrap/1-base/ecj-bootstrap.nix        |  71 +++
 .../bootstrap/1-base/ecj-javac-wrapper.nix    |  22 +
 .../bootstrap/1-base/ecj-javac-wrapper.sh     |  36 ++
 .../bootstrap/1-base/jamvm-1-bootstrap.nix    |  72 +++
 .../openjdk/bootstrap/1-base/jikes.nix        |  24 +
 .../2-prejdk/0001-ecj4-sources.patch          | 411 ++++++++++++++++++
 .../2-prejdk/0002-ecj4-manifest.patch         |  21 +
 .../bootstrap/2-prejdk/classpath-devel.nix    |  71 +++
 .../openjdk/bootstrap/2-prejdk/classpath.nix  |  42 ++
 .../bootstrap/2-prejdk/ecj4-bootstrap.nix     |  73 ++++
 .../openjdk/bootstrap/2-prejdk/jamvm.nix      |  54 +++
 .../openjdk/bootstrap/3-jdk/icedtea-7.nix     | 336 ++++++++++++++
 .../compilers/openjdk/bootstrap/bootstrap.nix |  61 +++
 .../openjdk/bootstrap/guix-patch.nix          |  10 +
 .../compilers/openjdk/bootstrap/todo.txt      |  42 ++
 pkgs/top-level/java-packages.nix              |   2 +
 23 files changed, 1907 insertions(+)
 create mode 100644 pkgs/development/compilers/openjdk/bootstrap/1-base/0001-ant-fix-JamVM-build-freeze.patch
 create mode 100644 pkgs/development/compilers/openjdk/bootstrap/1-base/0001-ecj-sources.patch
 create mode 100644 pkgs/development/compilers/openjdk/bootstrap/1-base/0001-jamvm-fix-off-by-one.patch
 create mode 100644 pkgs/development/compilers/openjdk/bootstrap/1-base/0002-ant-disable-testing.patch
 create mode 100644 pkgs/development/compilers/openjdk/bootstrap/1-base/0002-ecj-manifest.patch
 create mode 100644 pkgs/development/compilers/openjdk/bootstrap/1-base/ant-bootstrap.nix
 create mode 100644 pkgs/development/compilers/openjdk/bootstrap/1-base/classpath-bootstrap.nix
 create mode 100644 pkgs/development/compilers/openjdk/bootstrap/1-base/ecj-bootstrap.nix
 create mode 100644 pkgs/development/compilers/openjdk/bootstrap/1-base/ecj-javac-wrapper.nix
 create mode 100644 pkgs/development/compilers/openjdk/bootstrap/1-base/ecj-javac-wrapper.sh
 create mode 100644 pkgs/development/compilers/openjdk/bootstrap/1-base/jamvm-1-bootstrap.nix
 create mode 100644 pkgs/development/compilers/openjdk/bootstrap/1-base/jikes.nix
 create mode 100644 pkgs/development/compilers/openjdk/bootstrap/2-prejdk/0001-ecj4-sources.patch
 create mode 100644 pkgs/development/compilers/openjdk/bootstrap/2-prejdk/0002-ecj4-manifest.patch
 create mode 100644 pkgs/development/compilers/openjdk/bootstrap/2-prejdk/classpath-devel.nix
 create mode 100644 pkgs/development/compilers/openjdk/bootstrap/2-prejdk/classpath.nix
 create mode 100644 pkgs/development/compilers/openjdk/bootstrap/2-prejdk/ecj4-bootstrap.nix
 create mode 100644 pkgs/development/compilers/openjdk/bootstrap/2-prejdk/jamvm.nix
 create mode 100644 pkgs/development/compilers/openjdk/bootstrap/3-jdk/icedtea-7.nix
 create mode 100644 pkgs/development/compilers/openjdk/bootstrap/bootstrap.nix
 create mode 100644 pkgs/development/compilers/openjdk/bootstrap/guix-patch.nix
 create mode 100644 pkgs/development/compilers/openjdk/bootstrap/todo.txt

diff --git a/pkgs/development/compilers/openjdk/bootstrap/1-base/0001-ant-fix-JamVM-build-freeze.patch b/pkgs/development/compilers/openjdk/bootstrap/1-base/0001-ant-fix-JamVM-build-freeze.patch
new file mode 100644
index 000000000000..cb0f66e3e4f3
--- /dev/null
+++ b/pkgs/development/compilers/openjdk/bootstrap/1-base/0001-ant-fix-JamVM-build-freeze.patch
@@ -0,0 +1,26 @@
+From d272c098b4681fa3f620d1116498a354d69b2a9b Mon Sep 17 00:00:00 2001
+From: airone01 <airone01@proton.me>
+Date: Wed, 9 Dec 2026 17:19:46 +0100
+Subject: [PATCH 1/2] ant: fix JamVM build freeze
+
+Without these JamVM options the build may freeze (from Guix)
+---
+ bootstrap.sh | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/bootstrap.sh b/bootstrap.sh
+index 60b6ece..2aa4b48 100755
+--- a/bootstrap.sh
++++ b/bootstrap.sh
+@@ -151,7 +151,7 @@ chmod +x bin/antRun
+ 
+ echo ... Building Ant Distribution
+ 
+-"${JAVACMD}" -classpath "${CLASSPATH}" -Dant.home=. $ANT_OPTS org.apache.tools.ant.Main -emacs "$@" bootstrap
++"${JAVACMD}" -Xnocompact -Xnoinlining -classpath "${CLASSPATH}" -Dant.home=. $ANT_OPTS org.apache.tools.ant.Main -emacs "$@" bootstrap
+ ret=$?
+ if [ $ret != 0 ]; then
+   echo ... Failed Building Ant Distribution !
+-- 
+2.56.1
+
diff --git a/pkgs/development/compilers/openjdk/bootstrap/1-base/0001-ecj-sources.patch b/pkgs/development/compilers/openjdk/bootstrap/1-base/0001-ecj-sources.patch
new file mode 100644
index 000000000000..4155efd60c55
--- /dev/null
+++ b/pkgs/development/compilers/openjdk/bootstrap/1-base/0001-ecj-sources.patch
@@ -0,0 +1,339 @@
+From af0d3e9efffb544c9459c971d1d80bc3e7b2dcf6 Mon Sep 17 00:00:00 2001
+From: airone01 <airone01@proton.me>
+Date: Wed, 9 Dec 2026 19:11:10 +0100
+Subject: [PATCH 1/2] ecj: sources
+
+---
+ sources.txt | 320 ++++++++++++++++++++++++++++++++++++++++++++++++++++
+ 1 file changed, 320 insertions(+)
+ create mode 100644 sources.txt
+
+diff --git a/sources.txt b/sources.txt
+new file mode 100644
+index 0000000..ca6782e
+--- /dev/null
++++ b/sources.txt
+@@ -0,0 +1,320 @@
++org/eclipse/jdt/internal/compiler/DefaultErrorHandlingPolicies.java
++org/eclipse/jdt/internal/compiler/flow/InsideSubRoutineFlowContext.java
++org/eclipse/jdt/internal/compiler/flow/ExceptionHandlingFlowContext.java
++org/eclipse/jdt/internal/compiler/flow/FinallyFlowContext.java
++org/eclipse/jdt/internal/compiler/flow/LoopingFlowContext.java
++org/eclipse/jdt/internal/compiler/flow/FlowInfo.java
++org/eclipse/jdt/internal/compiler/flow/FlowContext.java
++org/eclipse/jdt/internal/compiler/flow/ConditionalFlowInfo.java
++org/eclipse/jdt/internal/compiler/flow/InitializationFlowContext.java
++org/eclipse/jdt/internal/compiler/flow/NullInfoRegistry.java
++org/eclipse/jdt/internal/compiler/flow/SwitchFlowContext.java
++org/eclipse/jdt/internal/compiler/flow/LabelFlowContext.java
++org/eclipse/jdt/internal/compiler/flow/UnconditionalFlowInfo.java
++org/eclipse/jdt/internal/compiler/ASTVisitor.java
++org/eclipse/jdt/internal/compiler/util/HashtableOfIntValues.java
++org/eclipse/jdt/internal/compiler/util/Util.java
++org/eclipse/jdt/internal/compiler/util/SimpleLookupTable.java
++org/eclipse/jdt/internal/compiler/util/FloatUtil.java
++org/eclipse/jdt/internal/compiler/util/CompoundNameVector.java
++org/eclipse/jdt/internal/compiler/util/HashtableOfObjectToInt.java
++org/eclipse/jdt/internal/compiler/util/GenericXMLWriter.java
++org/eclipse/jdt/internal/compiler/util/HashtableOfType.java
++org/eclipse/jdt/internal/compiler/util/HashtableOfLong.java
++org/eclipse/jdt/internal/compiler/util/SimpleNameVector.java
++org/eclipse/jdt/internal/compiler/util/SuffixConstants.java
++org/eclipse/jdt/internal/compiler/util/SimpleSet.java
++org/eclipse/jdt/internal/compiler/util/HashtableOfPackage.java
++org/eclipse/jdt/internal/compiler/util/HashtableOfInt.java
++org/eclipse/jdt/internal/compiler/util/HashtableOfObjectToIntArray.java
++org/eclipse/jdt/internal/compiler/util/HashtableOfObject.java
++org/eclipse/jdt/internal/compiler/util/ObjectVector.java
++org/eclipse/jdt/internal/compiler/util/Messages.java
++org/eclipse/jdt/internal/compiler/IProblemFactory.java
++org/eclipse/jdt/internal/compiler/batch/ClasspathLocation.java
++org/eclipse/jdt/internal/compiler/batch/Main.java
++org/eclipse/jdt/internal/compiler/batch/FileFinder.java
++org/eclipse/jdt/internal/compiler/batch/CompilationUnit.java
++org/eclipse/jdt/internal/compiler/batch/FileSystem.java
++org/eclipse/jdt/internal/compiler/batch/ClasspathJar.java
++org/eclipse/jdt/internal/compiler/batch/ClasspathSourceJar.java
++org/eclipse/jdt/internal/compiler/batch/ClasspathDirectory.java
++org/eclipse/jdt/internal/compiler/ConfigurableOption.java
++org/eclipse/jdt/internal/compiler/ICompilerRequestor.java
++org/eclipse/jdt/internal/compiler/ast/StringLiteral.java
++org/eclipse/jdt/internal/compiler/ast/ArrayInitializer.java
++org/eclipse/jdt/internal/compiler/ast/PostfixExpression.java
++org/eclipse/jdt/internal/compiler/ast/StringLiteralConcatenation.java
++org/eclipse/jdt/internal/compiler/ast/AssertStatement.java
++org/eclipse/jdt/internal/compiler/ast/TrueLiteral.java
++org/eclipse/jdt/internal/compiler/ast/JavadocImplicitTypeReference.java
++org/eclipse/jdt/internal/compiler/ast/Block.java
++org/eclipse/jdt/internal/compiler/ast/ASTNode.java
++org/eclipse/jdt/internal/compiler/ast/CompilationUnitDeclaration.java
++org/eclipse/jdt/internal/compiler/ast/Reference.java
++org/eclipse/jdt/internal/compiler/ast/NameReference.java
++org/eclipse/jdt/internal/compiler/ast/Annotation.java
++org/eclipse/jdt/internal/compiler/ast/AbstractVariableDeclaration.java
++org/eclipse/jdt/internal/compiler/ast/BinaryExpression.java
++org/eclipse/jdt/internal/compiler/ast/Argument.java
++org/eclipse/jdt/internal/compiler/ast/JavadocMessageSend.java
++org/eclipse/jdt/internal/compiler/ast/LongLiteral.java
++org/eclipse/jdt/internal/compiler/ast/FieldReference.java
++org/eclipse/jdt/internal/compiler/ast/LabeledStatement.java
++org/eclipse/jdt/internal/compiler/ast/ArrayTypeReference.java
++org/eclipse/jdt/internal/compiler/ast/LocalDeclaration.java
++org/eclipse/jdt/internal/compiler/ast/ArrayQualifiedTypeReference.java
++org/eclipse/jdt/internal/compiler/ast/CastExpression.java
++org/eclipse/jdt/internal/compiler/ast/ParameterizedQualifiedTypeReference.java
++org/eclipse/jdt/internal/compiler/ast/NullLiteral.java
++org/eclipse/jdt/internal/compiler/ast/BreakStatement.java
++org/eclipse/jdt/internal/compiler/ast/MagicLiteral.java
++org/eclipse/jdt/internal/compiler/ast/ParameterizedSingleTypeReference.java
++org/eclipse/jdt/internal/compiler/ast/InstanceOfExpression.java
++org/eclipse/jdt/internal/compiler/ast/SubRoutineStatement.java
++org/eclipse/jdt/internal/compiler/ast/SingleMemberAnnotation.java
++org/eclipse/jdt/internal/compiler/ast/EmptyStatement.java
++org/eclipse/jdt/internal/compiler/ast/QualifiedThisReference.java
++org/eclipse/jdt/internal/compiler/ast/CompoundAssignment.java
++org/eclipse/jdt/internal/compiler/ast/MarkerAnnotation.java
++org/eclipse/jdt/internal/compiler/ast/MessageSend.java
++org/eclipse/jdt/internal/compiler/ast/QualifiedSuperReference.java
++org/eclipse/jdt/internal/compiler/ast/NormalAnnotation.java
++org/eclipse/jdt/internal/compiler/ast/Wildcard.java
++org/eclipse/jdt/internal/compiler/ast/QualifiedNameReference.java
++org/eclipse/jdt/internal/compiler/ast/CharLiteral.java
++org/eclipse/jdt/internal/compiler/ast/SingleNameReference.java
++org/eclipse/jdt/internal/compiler/ast/FieldDeclaration.java
++org/eclipse/jdt/internal/compiler/ast/ConditionalExpression.java
++org/eclipse/jdt/internal/compiler/ast/IntLiteral.java
++org/eclipse/jdt/internal/compiler/ast/TryStatement.java
++org/eclipse/jdt/internal/compiler/ast/IntLiteralMinValue.java
++org/eclipse/jdt/internal/compiler/ast/AllocationExpression.java
++org/eclipse/jdt/internal/compiler/ast/ImportReference.java
++org/eclipse/jdt/internal/compiler/ast/JavadocAllocationExpression.java
++org/eclipse/jdt/internal/compiler/ast/JavadocFieldReference.java
++org/eclipse/jdt/internal/compiler/ast/OR_OR_Expression.java
++org/eclipse/jdt/internal/compiler/ast/JavadocArrayQualifiedTypeReference.java
++org/eclipse/jdt/internal/compiler/ast/WhileStatement.java
++org/eclipse/jdt/internal/compiler/ast/ExtendedStringLiteral.java
++org/eclipse/jdt/internal/compiler/ast/MemberValuePair.java
++org/eclipse/jdt/internal/compiler/ast/UnaryExpression.java
++org/eclipse/jdt/internal/compiler/ast/JavadocReturnStatement.java
++org/eclipse/jdt/internal/compiler/ast/TypeReference.java
++org/eclipse/jdt/internal/compiler/ast/IfStatement.java
++org/eclipse/jdt/internal/compiler/ast/ReturnStatement.java
++org/eclipse/jdt/internal/compiler/ast/Javadoc.java
++org/eclipse/jdt/internal/compiler/ast/SwitchStatement.java
++org/eclipse/jdt/internal/compiler/ast/ClassLiteralAccess.java
++org/eclipse/jdt/internal/compiler/ast/SynchronizedStatement.java
++org/eclipse/jdt/internal/compiler/ast/AND_AND_Expression.java
++org/eclipse/jdt/internal/compiler/ast/JavadocImportReference.java
++org/eclipse/jdt/internal/compiler/ast/ThisReference.java
++org/eclipse/jdt/internal/compiler/ast/DoubleLiteral.java
++org/eclipse/jdt/internal/compiler/ast/JavadocArgumentExpression.java
++org/eclipse/jdt/internal/compiler/ast/FloatLiteral.java
++org/eclipse/jdt/internal/compiler/ast/SingleTypeReference.java
++org/eclipse/jdt/internal/compiler/ast/Assignment.java
++org/eclipse/jdt/internal/compiler/ast/ArrayReference.java
++org/eclipse/jdt/internal/compiler/ast/DoStatement.java
++org/eclipse/jdt/internal/compiler/ast/TypeParameter.java
++org/eclipse/jdt/internal/compiler/ast/Expression.java
++org/eclipse/jdt/internal/compiler/ast/NumberLiteral.java
++org/eclipse/jdt/internal/compiler/ast/Clinit.java
++org/eclipse/jdt/internal/compiler/ast/PrefixExpression.java
++org/eclipse/jdt/internal/compiler/ast/JavadocArraySingleTypeReference.java
++org/eclipse/jdt/internal/compiler/ast/BranchStatement.java
++org/eclipse/jdt/internal/compiler/ast/EqualExpression.java
++org/eclipse/jdt/internal/compiler/ast/ExplicitConstructorCall.java
++org/eclipse/jdt/internal/compiler/ast/AnnotationMethodDeclaration.java
++org/eclipse/jdt/internal/compiler/ast/ForeachStatement.java
++org/eclipse/jdt/internal/compiler/ast/AbstractMethodDeclaration.java
++org/eclipse/jdt/internal/compiler/ast/Literal.java
++org/eclipse/jdt/internal/compiler/ast/CaseStatement.java
++org/eclipse/jdt/internal/compiler/ast/Initializer.java
++org/eclipse/jdt/internal/compiler/ast/OperatorIds.java
++org/eclipse/jdt/internal/compiler/ast/MethodDeclaration.java
++org/eclipse/jdt/internal/compiler/ast/LongLiteralMinValue.java
++org/eclipse/jdt/internal/compiler/ast/ArrayAllocationExpression.java
++org/eclipse/jdt/internal/compiler/ast/JavadocSingleTypeReference.java
++org/eclipse/jdt/internal/compiler/ast/SuperReference.java
++org/eclipse/jdt/internal/compiler/ast/Statement.java
++org/eclipse/jdt/internal/compiler/ast/JavadocQualifiedTypeReference.java
++org/eclipse/jdt/internal/compiler/ast/ThrowStatement.java
++org/eclipse/jdt/internal/compiler/ast/JavadocSingleNameReference.java
++org/eclipse/jdt/internal/compiler/ast/QualifiedTypeReference.java
++org/eclipse/jdt/internal/compiler/ast/TypeDeclaration.java
++org/eclipse/jdt/internal/compiler/ast/ContinueStatement.java
++org/eclipse/jdt/internal/compiler/ast/QualifiedAllocationExpression.java
++org/eclipse/jdt/internal/compiler/ast/ConstructorDeclaration.java
++org/eclipse/jdt/internal/compiler/ast/ForStatement.java
++org/eclipse/jdt/internal/compiler/ast/FalseLiteral.java
++org/eclipse/jdt/internal/compiler/ast/OperatorExpression.java
++org/eclipse/jdt/internal/compiler/IErrorHandlingPolicy.java
++org/eclipse/jdt/internal/compiler/parser/JavadocParser.java
++org/eclipse/jdt/internal/compiler/parser/JavadocTagConstants.java
++org/eclipse/jdt/internal/compiler/parser/TerminalTokens.java
++org/eclipse/jdt/internal/compiler/parser/RecoveredMethod.java
++org/eclipse/jdt/internal/compiler/parser/Scanner.java
++org/eclipse/jdt/internal/compiler/parser/AbstractCommentParser.java
++org/eclipse/jdt/internal/compiler/parser/NLSTag.java
++org/eclipse/jdt/internal/compiler/parser/RecoveredBlock.java
++org/eclipse/jdt/internal/compiler/parser/RecoveryScannerData.java
++org/eclipse/jdt/internal/compiler/parser/RecoveredUnit.java
++org/eclipse/jdt/internal/compiler/parser/RecoveredElement.java
++org/eclipse/jdt/internal/compiler/parser/ParserBasicInformation.java
++org/eclipse/jdt/internal/compiler/parser/Parser.java
++org/eclipse/jdt/internal/compiler/parser/RecoveryScanner.java
++org/eclipse/jdt/internal/compiler/parser/RecoveredField.java
++org/eclipse/jdt/internal/compiler/parser/RecoveredLocalVariable.java
++org/eclipse/jdt/internal/compiler/parser/diagnose/DiagnoseParser.java
++org/eclipse/jdt/internal/compiler/parser/diagnose/RangeUtil.java
++org/eclipse/jdt/internal/compiler/parser/diagnose/LexStream.java
++org/eclipse/jdt/internal/compiler/parser/RecoveredInitializer.java
++org/eclipse/jdt/internal/compiler/parser/RecoveredStatement.java
++org/eclipse/jdt/internal/compiler/parser/ScannerHelper.java
++org/eclipse/jdt/internal/compiler/parser/RecoveredImport.java
++org/eclipse/jdt/internal/compiler/parser/RecoveredType.java
++org/eclipse/jdt/internal/compiler/classfmt/MethodInfo.java
++org/eclipse/jdt/internal/compiler/classfmt/ClassFileStruct.java
++org/eclipse/jdt/internal/compiler/classfmt/AnnotationMethodInfo.java
++org/eclipse/jdt/internal/compiler/classfmt/ElementValuePairInfo.java
++org/eclipse/jdt/internal/compiler/classfmt/ClassFormatException.java
++org/eclipse/jdt/internal/compiler/classfmt/MethodInfoWithParameterAnnotations.java
++org/eclipse/jdt/internal/compiler/classfmt/MethodInfoWithAnnotations.java
++org/eclipse/jdt/internal/compiler/classfmt/FieldInfo.java
++org/eclipse/jdt/internal/compiler/classfmt/FieldInfoWithAnnotation.java
++org/eclipse/jdt/internal/compiler/classfmt/ClassFileConstants.java
++org/eclipse/jdt/internal/compiler/classfmt/AnnotationMethodInfoWithAnnotations.java
++org/eclipse/jdt/internal/compiler/classfmt/AnnotationInfo.java
++org/eclipse/jdt/internal/compiler/classfmt/InnerClassInfo.java
++org/eclipse/jdt/internal/compiler/classfmt/ClassFileReader.java
++org/eclipse/jdt/internal/compiler/CompilationResult.java
++org/eclipse/jdt/internal/compiler/problem/AbortCompilation.java
++org/eclipse/jdt/internal/compiler/problem/ProblemHandler.java
++org/eclipse/jdt/internal/compiler/problem/AbortCompilationUnit.java
++org/eclipse/jdt/internal/compiler/problem/ProblemReporter.java
++org/eclipse/jdt/internal/compiler/problem/DefaultProblemFactory.java
++org/eclipse/jdt/internal/compiler/problem/AbortType.java
++org/eclipse/jdt/internal/compiler/problem/DefaultProblem.java
++org/eclipse/jdt/internal/compiler/problem/AbortMethod.java
++org/eclipse/jdt/internal/compiler/problem/ShouldNotImplement.java
++org/eclipse/jdt/internal/compiler/problem/ProblemSeverities.java
++org/eclipse/jdt/internal/compiler/codegen/IntegerCache.java
++org/eclipse/jdt/internal/compiler/codegen/Opcodes.java
++org/eclipse/jdt/internal/compiler/codegen/StackMapFrame.java
++org/eclipse/jdt/internal/compiler/codegen/VerificationTypeInfo.java
++org/eclipse/jdt/internal/compiler/codegen/DoubleCache.java
++org/eclipse/jdt/internal/compiler/codegen/FloatCache.java
++org/eclipse/jdt/internal/compiler/codegen/CharArrayCache.java
++org/eclipse/jdt/internal/compiler/codegen/ObjectCache.java
++org/eclipse/jdt/internal/compiler/codegen/LongCache.java
++org/eclipse/jdt/internal/compiler/codegen/ConstantPool.java
++org/eclipse/jdt/internal/compiler/codegen/CodeStream.java
++org/eclipse/jdt/internal/compiler/codegen/StackMapFrameCodeStream.java
++org/eclipse/jdt/internal/compiler/codegen/ExceptionLabel.java
++org/eclipse/jdt/internal/compiler/codegen/BranchLabel.java
++org/eclipse/jdt/internal/compiler/codegen/AttributeNamesConstants.java
++org/eclipse/jdt/internal/compiler/codegen/CaseLabel.java
++org/eclipse/jdt/internal/compiler/codegen/CachedIndexEntry.java
++org/eclipse/jdt/internal/compiler/codegen/Label.java
++org/eclipse/jdt/internal/compiler/IDebugRequestor.java
++org/eclipse/jdt/internal/compiler/ClassFile.java
++org/eclipse/jdt/internal/compiler/env/IBinaryField.java
++org/eclipse/jdt/internal/compiler/env/ISourceMethod.java
++org/eclipse/jdt/internal/compiler/env/NameEnvironmentAnswer.java
++org/eclipse/jdt/internal/compiler/env/ISourceImport.java
++org/eclipse/jdt/internal/compiler/env/IBinaryNestedType.java
++org/eclipse/jdt/internal/compiler/env/IDependent.java
++org/eclipse/jdt/internal/compiler/env/ClassSignature.java
++org/eclipse/jdt/internal/compiler/env/ICompilationUnit.java
++org/eclipse/jdt/internal/compiler/env/IGenericMethod.java
++org/eclipse/jdt/internal/compiler/env/AccessRestriction.java
++org/eclipse/jdt/internal/compiler/env/ISourceField.java
++org/eclipse/jdt/internal/compiler/env/IBinaryMethod.java
++org/eclipse/jdt/internal/compiler/env/ISourceType.java
++org/eclipse/jdt/internal/compiler/env/IGenericField.java
++org/eclipse/jdt/internal/compiler/env/AccessRule.java
++org/eclipse/jdt/internal/compiler/env/IGenericType.java
++org/eclipse/jdt/internal/compiler/env/IBinaryAnnotation.java
++org/eclipse/jdt/internal/compiler/env/EnumConstantSignature.java
++org/eclipse/jdt/internal/compiler/env/IBinaryElementValuePair.java
++org/eclipse/jdt/internal/compiler/env/AccessRuleSet.java
++org/eclipse/jdt/internal/compiler/env/IBinaryType.java
++org/eclipse/jdt/internal/compiler/env/INameEnvironment.java
++org/eclipse/jdt/internal/compiler/ClassFilePool.java
++org/eclipse/jdt/internal/compiler/impl/ByteConstant.java
++org/eclipse/jdt/internal/compiler/impl/CompilerOptions.java
++org/eclipse/jdt/internal/compiler/impl/BooleanConstant.java
++org/eclipse/jdt/internal/compiler/impl/ShortConstant.java
++org/eclipse/jdt/internal/compiler/impl/StringConstant.java
++org/eclipse/jdt/internal/compiler/impl/IntConstant.java
++org/eclipse/jdt/internal/compiler/impl/DoubleConstant.java
++org/eclipse/jdt/internal/compiler/impl/Constant.java
++org/eclipse/jdt/internal/compiler/impl/ITypeRequestor.java
++org/eclipse/jdt/internal/compiler/impl/ReferenceContext.java
++org/eclipse/jdt/internal/compiler/impl/CharConstant.java
++org/eclipse/jdt/internal/compiler/impl/FloatConstant.java
++org/eclipse/jdt/internal/compiler/impl/LongConstant.java
++org/eclipse/jdt/internal/compiler/lookup/UnresolvedAnnotationBinding.java
++org/eclipse/jdt/internal/compiler/lookup/MethodVerifier15.java
++org/eclipse/jdt/internal/compiler/lookup/ProblemPackageBinding.java
++org/eclipse/jdt/internal/compiler/lookup/SignatureWrapper.java
++org/eclipse/jdt/internal/compiler/lookup/ProblemFieldBinding.java
++org/eclipse/jdt/internal/compiler/lookup/MemberTypeBinding.java
++org/eclipse/jdt/internal/compiler/lookup/SourceTypeBinding.java
++org/eclipse/jdt/internal/compiler/lookup/MethodScope.java
++org/eclipse/jdt/internal/compiler/lookup/BinaryTypeBinding.java
++org/eclipse/jdt/internal/compiler/lookup/SyntheticArgumentBinding.java
++org/eclipse/jdt/internal/compiler/lookup/ClassScope.java
++org/eclipse/jdt/internal/compiler/lookup/MissingBinaryTypeBinding.java
++org/eclipse/jdt/internal/compiler/lookup/MethodBinding.java
++org/eclipse/jdt/internal/compiler/lookup/Scope.java
++org/eclipse/jdt/internal/compiler/lookup/PackageBinding.java
++org/eclipse/jdt/internal/compiler/lookup/ProblemReasons.java
++org/eclipse/jdt/internal/compiler/lookup/TypeConstants.java
++org/eclipse/jdt/internal/compiler/lookup/ParameterizedMethodBinding.java
++org/eclipse/jdt/internal/compiler/lookup/ParameterizedGenericMethodBinding.java
++org/eclipse/jdt/internal/compiler/lookup/WildcardBinding.java
++org/eclipse/jdt/internal/compiler/lookup/FieldBinding.java
++org/eclipse/jdt/internal/compiler/lookup/BaseTypeBinding.java
++org/eclipse/jdt/internal/compiler/lookup/ExtraCompilerModifiers.java
++org/eclipse/jdt/internal/compiler/lookup/InnerEmulationDependency.java
++org/eclipse/jdt/internal/compiler/lookup/CompilationUnitScope.java
++org/eclipse/jdt/internal/compiler/lookup/RawTypeBinding.java
++org/eclipse/jdt/internal/compiler/lookup/ProblemReferenceBinding.java
++org/eclipse/jdt/internal/compiler/lookup/InvocationSite.java
++org/eclipse/jdt/internal/compiler/lookup/ParameterizedFieldBinding.java
++org/eclipse/jdt/internal/compiler/lookup/LocalTypeBinding.java
++org/eclipse/jdt/internal/compiler/lookup/TypeIds.java
++org/eclipse/jdt/internal/compiler/lookup/VariableBinding.java
++org/eclipse/jdt/internal/compiler/lookup/ImportBinding.java
++org/eclipse/jdt/internal/compiler/lookup/LocalVariableBinding.java
++org/eclipse/jdt/internal/compiler/lookup/Substitution.java
++org/eclipse/jdt/internal/compiler/lookup/TypeBinding.java
++org/eclipse/jdt/internal/compiler/lookup/UpdatedMethodBinding.java
++org/eclipse/jdt/internal/compiler/lookup/ProblemBinding.java
++org/eclipse/jdt/internal/compiler/lookup/TagBits.java
++org/eclipse/jdt/internal/compiler/lookup/AnnotationHolder.java
++org/eclipse/jdt/internal/compiler/lookup/BlockScope.java
++org/eclipse/jdt/internal/compiler/lookup/ImportConflictBinding.java
++org/eclipse/jdt/internal/compiler/lookup/SyntheticMethodBinding.java
++org/eclipse/jdt/internal/compiler/lookup/UnresolvedReferenceBinding.java
++org/eclipse/jdt/internal/compiler/lookup/NestedTypeBinding.java
++org/eclipse/jdt/internal/compiler/lookup/ProblemMethodBinding.java
++org/eclipse/jdt/internal/compiler/lookup/AnnotationBinding.java
++org/eclipse/jdt/internal/compiler/lookup/LookupEnvironment.java
++org/eclipse/jdt/internal/compiler/lookup/ElementValuePair.java
++org/eclipse/jdt/internal/compiler/lookup/ReferenceBinding.java
++org/eclipse/jdt/internal/compiler/lookup/SyntheticFieldBinding.java
++org/eclipse/jdt/internal/compiler/lookup/TypeVariableBinding.java
++org/eclipse/jdt/internal/compiler/lookup/CaptureBinding.java
++org/eclipse/jdt/internal/compiler/lookup/ParameterizedTypeBinding.java
++org/eclipse/jdt/internal/compiler/lookup/ArrayBinding.java
++org/eclipse/jdt/internal/compiler/lookup/Binding.java
++org/eclipse/jdt/internal/compiler/lookup/MethodVerifier.java
++org/eclipse/jdt/internal/compiler/Compiler.java
++org/eclipse/jdt/core/compiler/InvalidInputException.java
++org/eclipse/jdt/core/compiler/CharOperation.java
++org/eclipse/jdt/core/compiler/IProblem.java
++org/eclipse/jdt/core/compiler/CategorizedProblem.java
+-- 
+2.56.1
+
diff --git a/pkgs/development/compilers/openjdk/bootstrap/1-base/0001-jamvm-fix-off-by-one.patch b/pkgs/development/compilers/openjdk/bootstrap/1-base/0001-jamvm-fix-off-by-one.patch
new file mode 100644
index 000000000000..27587ece66e8
--- /dev/null
+++ b/pkgs/development/compilers/openjdk/bootstrap/1-base/0001-jamvm-fix-off-by-one.patch
@@ -0,0 +1,25 @@
+From 35a0039dbe7e63a29668343228a8b67d3502fe63 Mon Sep 17 00:00:00 2001
+From: airone01 <airone01@proton.me>
+Date: Wed, 9 Dec 2026 18:17:30 +0100
+Subject: [PATCH] jamvm: fix off-by-one
+
+---
+ src/class.c | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/src/class.c b/src/class.c
+index 50232c2..1e0cf9b 100755
+--- a/src/class.c
++++ b/src/class.c
+@@ -601,7 +601,7 @@ Class *createArrayClass(char *classname, Object *class_loader) {
+         classblock->dim = CLASS_CB(comp_class)->dim + 1;
+     } else { 
+         if(classname[1] == 'L') {
+-            char element_name[len-2];
++            char element_name[len-1];
+ 
+             strcpy(element_name, classname + 2);
+             element_name[len-3] = '\0';
+-- 
+2.56.1
+
diff --git a/pkgs/development/compilers/openjdk/bootstrap/1-base/0002-ant-disable-testing.patch b/pkgs/development/compilers/openjdk/bootstrap/1-base/0002-ant-disable-testing.patch
new file mode 100644
index 000000000000..8be48722bdc9
--- /dev/null
+++ b/pkgs/development/compilers/openjdk/bootstrap/1-base/0002-ant-disable-testing.patch
@@ -0,0 +1,25 @@
+From a53a8668028e57ccbd72096762058e7201247a5f Mon Sep 17 00:00:00 2001
+From: airone01 <airone01@proton.me>
+Date: Wed, 9 Dec 2026 17:21:42 +0100
+Subject: [PATCH 2/2] ant: disable testing
+
+---
+ build.xml | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/build.xml b/build.xml
+index 0b01d68..21b29ed 100644
+--- a/build.xml
++++ b/build.xml
+@@ -884,7 +884,7 @@
+        ===================================================================
+   -->
+   <target name="dist-lite"
+-    depends="jars,test-jar"
++    depends="jars"
+     description="--> creates a minimum distribution to run Apache Ant">
+ 
+     <mkdir dir="${dist.dir}"/>
+-- 
+2.56.1
+
diff --git a/pkgs/development/compilers/openjdk/bootstrap/1-base/0002-ecj-manifest.patch b/pkgs/development/compilers/openjdk/bootstrap/1-base/0002-ecj-manifest.patch
new file mode 100644
index 000000000000..8f619052e59c
--- /dev/null
+++ b/pkgs/development/compilers/openjdk/bootstrap/1-base/0002-ecj-manifest.patch
@@ -0,0 +1,21 @@
+From afc213e511c1ba33f5571118e1ab868968c61654 Mon Sep 17 00:00:00 2001
+From: airone01 <airone01@proton.me>
+Date: Wed, 9 Dec 2026 19:14:18 +0100
+Subject: [PATCH 2/2] ecj: manifest
+
+---
+ manifest | 2 ++
+ 1 file changed, 2 insertions(+)
+ create mode 100644 manifest
+
+diff --git a/manifest b/manifest
+new file mode 100644
+index 0000000..94608db
+--- /dev/null
++++ b/manifest
+@@ -0,0 +1,2 @@
++Manifest-Version: 1.0
++Main-Class: org.eclipse.jdt.internal.compiler.batch.Main
+-- 
+2.56.1
+
diff --git a/pkgs/development/compilers/openjdk/bootstrap/1-base/ant-bootstrap.nix b/pkgs/development/compilers/openjdk/bootstrap/1-base/ant-bootstrap.nix
new file mode 100644
index 000000000000..a29811a56d60
--- /dev/null
+++ b/pkgs/development/compilers/openjdk/bootstrap/1-base/ant-bootstrap.nix
@@ -0,0 +1,69 @@
+{
+  fetchurl,
+  jamvm-1-bootstrap,
+  jikes,
+  lib,
+  stdenvNoCC,
+  stripJavaArchivesHook,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "ant";
+  # Ant 1.10.x and 1.9.x cannot be used because they respectively require Java 8
+  # and generics support. 1.8.4 is the last version that only uses features that
+  # Jikes supports.
+  version = "1.8.4";
+
+  src = fetchurl {
+    url = "mirror://apache/ant/source/apache-ant-${finalAttrs.version}-src.tar.bz2";
+    sha256 = "1cg0lga887qz5iizh6mlkxp01lciymrhmp7wzxpl6zpnldxmzrjx";
+  };
+
+  patches = [
+    ./0001-ant-fix-JamVM-build-freeze.patch
+    ./0002-ant-disable-testing.patch
+  ];
+
+  nativeBuildInputs = [
+    jamvm-1-bootstrap
+    jikes
+    stripJavaArchivesHook
+  ];
+
+  env = {
+    JAVA_HOME = jamvm-1-bootstrap;
+    JAVACMD = lib.getExe jamvm-1-bootstrap;
+    JAVAC = lib.getExe jikes;
+    CLASSPATH = "${jamvm-1-bootstrap}/lib/rt.jar";
+    # Use jikes for <javac> tasks
+    ANT_OPTS = "-Dbuild.compiler=jikes";
+    BOOTJAVAC_OPTS = "-nowarn";
+  };
+
+  dontConfigure = true;
+
+  buildPhase = ''
+    runHook preBuild
+
+    export HOME="$TMPDIR"
+    touch "$HOME/.ant.properties"
+    bash bootstrap.sh
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    cp -r bootstrap $out
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Java applications builder tool";
+    homepage = "https://ant.apache.org/";
+    maintainers = [ ];
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/development/compilers/openjdk/bootstrap/1-base/classpath-bootstrap.nix b/pkgs/development/compilers/openjdk/bootstrap/1-base/classpath-bootstrap.nix
new file mode 100644
index 000000000000..5644c8fa47b8
--- /dev/null
+++ b/pkgs/development/compilers/openjdk/bootstrap/1-base/classpath-bootstrap.nix
@@ -0,0 +1,54 @@
+{
+  fastjar,
+  fetchGuixPatch,
+  fetchurl,
+  file,
+  jikes,
+  lib,
+  pkg-config,
+  stdenv,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "classpath";
+  version = "0.93";
+
+  src = fetchurl {
+    url = "mirror://gnu/classpath/classpath-${finalAttrs.version}.tar.gz";
+    sha256 = "0i99wf9xd3hw1sj2sazychb9prx8nadxh2clgvk3zlmb28v0jbfz";
+  };
+
+  patches = [
+    (fetchGuixPatch "classpath-aarch64-support.patch" "0m5ashj8lqhwpswabbi1yawh7vvbaxdg5dnm9p8r4m3bcsws1rq2")
+    (fetchGuixPatch "classpath-miscompilation.patch" "17nwlvhn2zlj1gbyp1vg9ydff89qw4zylawnh3wkp2zq46ngi0i5")
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+    jikes
+    fastjar
+    file # Silences a configure step
+  ];
+
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration";
+  env.JAVAC = lib.getExe jikes;
+
+  configureFlags = [
+    # Most features are not needed for bootstrapping
+    "--disable-gtk-peer"
+    "--disable-gconf-peer"
+    "--disable-plugin"
+    "--disable-Werror"
+    "--disable-alsa"
+    "--disable-gmp"
+    "--disable-dssi"
+    "--disable-gjdoc"
+  ];
+
+  meta = {
+    description = "Essential libraries for Java";
+    homepage = "https://www.gnu.org/software/classpath/";
+    maintainers = [ ];
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/development/compilers/openjdk/bootstrap/1-base/ecj-bootstrap.nix b/pkgs/development/compilers/openjdk/bootstrap/1-base/ecj-bootstrap.nix
new file mode 100644
index 000000000000..2c8d7cd01b93
--- /dev/null
+++ b/pkgs/development/compilers/openjdk/bootstrap/1-base/ecj-bootstrap.nix
@@ -0,0 +1,71 @@
+{
+  ant-bootstrap,
+  fastjar,
+  fetchurl,
+  jamvm-1-bootstrap,
+  jikes,
+  lib,
+  stdenvNoCC,
+  stripJavaArchivesHook,
+  unzip,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "ecj-bootstrap";
+  version = "3.2.2";
+
+  src = fetchurl {
+    url = "http://archive.eclipse.org/eclipse/downloads/drops/R-${finalAttrs.version}-200702121330/ecjsrc.zip";
+    sha256 = "05hj82kxd23qaglsjkaqcj944riisjha7acf7h3ljhrjyljx8307";
+  };
+
+  sourceRoot = ".";
+
+  patches = [
+    # `find org -type f -name '*.java'`
+    ./0001-ecj-sources.patch
+    ./0002-ecj-manifest.patch
+  ];
+
+  nativeBuildInputs = [
+    unzip
+    fastjar
+    jikes
+    stripJavaArchivesHook
+  ];
+
+  dontConfigure = true;
+
+  buildPhase = ''
+    runHook preBuild
+
+    # rt.jar
+    export CLASSPATH="${jamvm-1-bootstrap}/lib/rt.jar:${
+      lib.concatMapStringsSep ":" (j: "${ant-bootstrap}/lib/${j}") [
+        "ant.jar"
+        "ant-launcher.jar"
+      ]
+    }"
+
+    # Classes and the .properties/.rsc resources ECJ loads at runtime
+    jikes -nowarn @sources.txt
+    fastjar cvfm ecj-bootstrap.jar manifest org > /dev/null
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 ecj-bootstrap.jar -t $out/share/java
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Eclipse Java development tools core batch compiler";
+    homepage = "https://eclipse.org";
+    maintainers = [ ];
+    license = lib.licenses.epl10;
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/development/compilers/openjdk/bootstrap/1-base/ecj-javac-wrapper.nix b/pkgs/development/compilers/openjdk/bootstrap/1-base/ecj-javac-wrapper.nix
new file mode 100644
index 000000000000..d86f9cba2202
--- /dev/null
+++ b/pkgs/development/compilers/openjdk/bootstrap/1-base/ecj-javac-wrapper.nix
@@ -0,0 +1,22 @@
+{
+  classpath-bootstrap,
+  ecj-bootstrap,
+  jamvm-1-bootstrap,
+  lib,
+  replaceVars,
+  runCommand,
+  runtimeShell,
+}:
+let
+  cp = "${classpath-bootstrap}/share/classpath";
+in
+runCommand "ecj-javac-wrapper" { meta.mainProgram = "javac"; } ''
+  install -Dm755 ${
+    replaceVars ./ecj-javac-wrapper.sh {
+      shell = runtimeShell;
+      ecjJar = "${ecj-bootstrap}/share/java/ecj-bootstrap.jar";
+      jamvm = lib.getExe jamvm-1-bootstrap;
+      bootclasspath = "${cp}/glibj.zip:${cp}/tools.zip";
+    }
+  } $out/bin/javac
+''
diff --git a/pkgs/development/compilers/openjdk/bootstrap/1-base/ecj-javac-wrapper.sh b/pkgs/development/compilers/openjdk/bootstrap/1-base/ecj-javac-wrapper.sh
new file mode 100644
index 000000000000..c0ef2f10f6a0
--- /dev/null
+++ b/pkgs/development/compilers/openjdk/bootstrap/1-base/ecj-javac-wrapper.sh
@@ -0,0 +1,36 @@
+#!@shell@
+# javac-compatible frontend for ECJ running on JamVM (port of ecj-javac-wrapper).
+set -eu
+
+export CLASSPATH="@ecjJar@${CLASSPATH:+:$CLASSPATH}"
+
+vm_args=()
+ecj_args=()
+has_bootcp="" has_source="" has_target="" has_cp=""
+
+for arg in "$@"; do
+  case "$arg" in
+  -J*)
+    vm_args+=("${arg#-J}")
+    continue
+    ;;
+  -bootclasspath) has_bootcp=1 ;;
+  -source) has_source=1 ;;
+  -target) has_target=1 ;;
+  -cp | -classpath) has_cp=1 ;;
+  esac
+  ecj_args+=("$arg")
+done
+
+if [ "$#" -eq 0 ]; then
+  echo "javac: no arguments given!" >&2
+  exit 1
+fi
+
+# ECJ rejets duplicate -bootclasspath/-source/-target, so only add missing ones.
+[ -n "$has_cp" ] || ecj_args=(-cp . "${ecj_args[@]}")
+[ -n "$has_target" ] || ecj_args=(-target 1.5 "${ecj_args[@]}")
+[ -n "$has_source" ] || ecj_args=(-source 1.5 "${ecj_args[@]}")
+[ -n "$has_bootcp" ] || ecj_args=(-bootclasspath "@bootclasspath@" "${ecj_args[@]}")
+
+exec @jamvm@ "${vm_args[@]}" org.eclipse.jdt.internal.compiler.batch.Main -nowarn "${ecj_args[@]}"
diff --git a/pkgs/development/compilers/openjdk/bootstrap/1-base/jamvm-1-bootstrap.nix b/pkgs/development/compilers/openjdk/bootstrap/1-base/jamvm-1-bootstrap.nix
new file mode 100644
index 000000000000..f40f9a4294df
--- /dev/null
+++ b/pkgs/development/compilers/openjdk/bootstrap/1-base/jamvm-1-bootstrap.nix
@@ -0,0 +1,72 @@
+{
+  autoreconfHook,
+  classpath-bootstrap,
+  fetchurl,
+  fetchGuixPatch,
+  jikes,
+  lib,
+  libffi,
+  stdenv,
+  strip-nondeterminism,
+  zip,
+  zlib,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "jamvm";
+  version = "1.5.1";
+  __structuredAttrs = true;
+
+  src = fetchurl {
+    url = "mirror://sourceforge/jamvm/jamvm/JamVM%20${finalAttrs.version}/jamvm-${finalAttrs.version}.tar.gz";
+    sha256 = "06lhi03l3b0h48pc7x58bk9my2nrcf1flpmglvys3wyad6yraf36";
+  };
+
+  patches = [
+    ./0001-jamvm-fix-off-by-one.patch
+    (fetchGuixPatch "jamvm-1.5.1-aarch64-support.patch" "15vnxq9kzg73l428q12f5v2w5bcaazcqljx47xwi5863c84qg3lc")
+    (fetchGuixPatch "jamvm-1.5.1-armv7-support.patch" "1iw6fazr7mx7vl9p6f64l08bjlwpcrbkz6klbwl1fj90d7r3a2bf")
+  ];
+
+  postPatch = ''
+    # Opaque classes
+    rm -v lib/classes.zip
+  '';
+
+  postFixup = ''
+    # `zip -r` during records file modification time, so we need to strip
+    strip-nondeterminism $out/share/jamvm/classes.zip
+  '';
+
+  nativeBuildInputs = [
+    strip-nondeterminism
+    jikes
+    zip
+  ]
+  ++ lib.optional stdenv.hostPlatform.isAarch64 autoreconfHook;
+  buildInputs = [
+    classpath-bootstrap
+    libffi
+    zlib
+  ];
+
+  env.NIX_CFLAGS_COMPILE = ''
+    -Wno-error=implicit-function-declaration
+    -Wno-error=incompatible-pointer-types
+  '';
+
+  configureFlags = [
+    "--with-classpath-install-dir=${classpath-bootstrap}"
+    "--disable-int-caching"
+    "--enable-runtime-reloc-checks"
+    "--enable-ffi"
+  ];
+
+  meta = {
+    description = "Small Java Virtual Machine";
+    homepage = "https://jamvm.sourceforge.net/";
+    maintainers = [ ];
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.unix;
+    mainProgram = "jamvm";
+  };
+})
diff --git a/pkgs/development/compilers/openjdk/bootstrap/1-base/jikes.nix b/pkgs/development/compilers/openjdk/bootstrap/1-base/jikes.nix
new file mode 100644
index 000000000000..f2b994d938be
--- /dev/null
+++ b/pkgs/development/compilers/openjdk/bootstrap/1-base/jikes.nix
@@ -0,0 +1,24 @@
+{
+  fetchurl,
+  lib,
+  stdenv,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "jikes";
+  version = "1.22";
+
+  # Using source tarball because we can use 'mirror://', and also compare the hash against Guix's
+  src = fetchurl {
+    url = "mirror://sourceforge/jikes/Jikes/${finalAttrs.version}/jikes-${finalAttrs.version}.tar.bz2";
+    sha256 = "1qqldrp74pzpy5ly421srqn30qppmm9cvjiqdngk8hf47dv2rc0c";
+  };
+
+  meta = {
+    description = "Java source-to-bytecode compiler written in C++";
+    homepage = "https://jikes.sourceforge.net/";
+    maintainers = [ ];
+    license = lib.licenses.ipl10;
+    platforms = lib.platforms.unix;
+    mainProgram = "jikes";
+  };
+})
diff --git a/pkgs/development/compilers/openjdk/bootstrap/2-prejdk/0001-ecj4-sources.patch b/pkgs/development/compilers/openjdk/bootstrap/2-prejdk/0001-ecj4-sources.patch
new file mode 100644
index 000000000000..e76e17c46ac0
--- /dev/null
+++ b/pkgs/development/compilers/openjdk/bootstrap/2-prejdk/0001-ecj4-sources.patch
@@ -0,0 +1,411 @@
+From a7f214f1b31c99f54c04ab5c93bce691ca224b54 Mon Sep 17 00:00:00 2001
+From: airone01 <airone01@proton.me>
+Date: Thu, 10 Dec 2026 17:23:55 +0100
+Subject: [PATCH 1/2] ecj4: sources
+
+---
+ sources.txt | 392 ++++++++++++++++++++++++++++++++++++++++++++++++++++
+ 1 file changed, 392 insertions(+)
+ create mode 100644 sources.txt
+
+diff --git a/sources.txt b/sources.txt
+new file mode 100644
+index 0000000..ac4da23
+--- /dev/null
++++ b/sources.txt
+@@ -0,0 +1,392 @@
++org/eclipse/jdt/internal/compiler/DefaultErrorHandlingPolicies.java
++org/eclipse/jdt/internal/compiler/ProcessTaskManager.java
++org/eclipse/jdt/internal/compiler/flow/InsideSubRoutineFlowContext.java
++org/eclipse/jdt/internal/compiler/flow/ExceptionHandlingFlowContext.java
++org/eclipse/jdt/internal/compiler/flow/FinallyFlowContext.java
++org/eclipse/jdt/internal/compiler/flow/LoopingFlowContext.java
++org/eclipse/jdt/internal/compiler/flow/FlowInfo.java
++org/eclipse/jdt/internal/compiler/flow/FlowContext.java
++org/eclipse/jdt/internal/compiler/flow/ConditionalFlowInfo.java
++org/eclipse/jdt/internal/compiler/flow/InitializationFlowContext.java
++org/eclipse/jdt/internal/compiler/flow/NullInfoRegistry.java
++org/eclipse/jdt/internal/compiler/flow/SwitchFlowContext.java
++org/eclipse/jdt/internal/compiler/flow/LabelFlowContext.java
++org/eclipse/jdt/internal/compiler/flow/UnconditionalFlowInfo.java
++org/eclipse/jdt/internal/compiler/ASTVisitor.java
++org/eclipse/jdt/internal/compiler/util/HashtableOfIntValues.java
++org/eclipse/jdt/internal/compiler/util/Util.java
++org/eclipse/jdt/internal/compiler/util/SimpleLookupTable.java
++org/eclipse/jdt/internal/compiler/util/FloatUtil.java
++org/eclipse/jdt/internal/compiler/util/HashSetOfInt.java
++org/eclipse/jdt/internal/compiler/util/SimpleSetOfCharArray.java
++org/eclipse/jdt/internal/compiler/util/CompoundNameVector.java
++org/eclipse/jdt/internal/compiler/util/HashtableOfObjectToInt.java
++org/eclipse/jdt/internal/compiler/util/GenericXMLWriter.java
++org/eclipse/jdt/internal/compiler/util/HashtableOfType.java
++org/eclipse/jdt/internal/compiler/util/HashtableOfLong.java
++org/eclipse/jdt/internal/compiler/util/SimpleNameVector.java
++org/eclipse/jdt/internal/compiler/util/SuffixConstants.java
++org/eclipse/jdt/internal/compiler/util/SimpleSet.java
++org/eclipse/jdt/internal/compiler/util/HashtableOfPackage.java
++org/eclipse/jdt/internal/compiler/util/ManifestAnalyzer.java
++org/eclipse/jdt/internal/compiler/util/HashtableOfInt.java
++org/eclipse/jdt/internal/compiler/util/HashtableOfObjectToIntArray.java
++org/eclipse/jdt/internal/compiler/util/HashtableOfObject.java
++org/eclipse/jdt/internal/compiler/util/ObjectVector.java
++org/eclipse/jdt/internal/compiler/util/Messages.java
++org/eclipse/jdt/internal/compiler/IProblemFactory.java
++org/eclipse/jdt/internal/compiler/apt/dispatch/AnnotationDiscoveryVisitor.java
++org/eclipse/jdt/internal/compiler/apt/dispatch/BaseMessagerImpl.java
++org/eclipse/jdt/internal/compiler/apt/dispatch/AptProblem.java
++org/eclipse/jdt/internal/compiler/apt/dispatch/ProcessorInfo.java
++org/eclipse/jdt/internal/compiler/apt/dispatch/IProcessorProvider.java
++org/eclipse/jdt/internal/compiler/apt/dispatch/BaseAnnotationProcessorManager.java
++org/eclipse/jdt/internal/compiler/apt/dispatch/BatchProcessingEnvImpl.java
++org/eclipse/jdt/internal/compiler/apt/dispatch/HookedJavaFileObject.java
++org/eclipse/jdt/internal/compiler/apt/dispatch/BatchMessagerImpl.java
++org/eclipse/jdt/internal/compiler/apt/dispatch/RoundEnvImpl.java
++org/eclipse/jdt/internal/compiler/apt/dispatch/BatchFilerImpl.java
++org/eclipse/jdt/internal/compiler/apt/dispatch/BaseProcessingEnvImpl.java
++org/eclipse/jdt/internal/compiler/apt/dispatch/RoundDispatcher.java
++org/eclipse/jdt/internal/compiler/apt/dispatch/BatchAnnotationProcessorManager.java
++org/eclipse/jdt/internal/compiler/apt/util/Util.java
++org/eclipse/jdt/internal/compiler/apt/util/ArchiveFileObject.java
++org/eclipse/jdt/internal/compiler/apt/util/Options.java
++org/eclipse/jdt/internal/compiler/apt/util/EclipseFileManager.java
++org/eclipse/jdt/internal/compiler/apt/util/EclipseFileObject.java
++org/eclipse/jdt/internal/compiler/apt/util/ManyToMany.java
++org/eclipse/jdt/internal/compiler/apt/util/Archive.java
++org/eclipse/jdt/internal/compiler/apt/model/WildcardTypeImpl.java
++org/eclipse/jdt/internal/compiler/apt/model/TypeMirrorImpl.java
++org/eclipse/jdt/internal/compiler/apt/model/AnnotationMirrorImpl.java
++org/eclipse/jdt/internal/compiler/apt/model/TypeVariableImpl.java
++org/eclipse/jdt/internal/compiler/apt/model/VariableElementImpl.java
++org/eclipse/jdt/internal/compiler/apt/model/ExecutableElementImpl.java
++org/eclipse/jdt/internal/compiler/apt/model/NoTypeImpl.java
++org/eclipse/jdt/internal/compiler/apt/model/ArrayTypeImpl.java
++org/eclipse/jdt/internal/compiler/apt/model/IElementInfo.java
++org/eclipse/jdt/internal/compiler/apt/model/ErrorTypeImpl.java
++org/eclipse/jdt/internal/compiler/apt/model/ErrorTypeElement.java
++org/eclipse/jdt/internal/compiler/apt/model/DeclaredTypeImpl.java
++org/eclipse/jdt/internal/compiler/apt/model/Factory.java
++org/eclipse/jdt/internal/compiler/apt/model/AnnotationMemberValue.java
++org/eclipse/jdt/internal/compiler/apt/model/NameImpl.java
++org/eclipse/jdt/internal/compiler/apt/model/PrimitiveTypeImpl.java
++org/eclipse/jdt/internal/compiler/apt/model/ElementsImpl.java
++org/eclipse/jdt/internal/compiler/apt/model/TypeElementImpl.java
++org/eclipse/jdt/internal/compiler/apt/model/ExecutableTypeImpl.java
++org/eclipse/jdt/internal/compiler/apt/model/PackageElementImpl.java
++org/eclipse/jdt/internal/compiler/apt/model/TypesImpl.java
++org/eclipse/jdt/internal/compiler/apt/model/AnnotationValueImpl.java
++org/eclipse/jdt/internal/compiler/apt/model/ElementImpl.java
++org/eclipse/jdt/internal/compiler/apt/model/TypeParameterElementImpl.java
++org/eclipse/jdt/internal/compiler/batch/ClasspathLocation.java
++org/eclipse/jdt/internal/compiler/batch/Main.java
++org/eclipse/jdt/internal/compiler/batch/FileFinder.java
++org/eclipse/jdt/internal/compiler/batch/CompilationUnit.java
++org/eclipse/jdt/internal/compiler/batch/FileSystem.java
++org/eclipse/jdt/internal/compiler/batch/ClasspathJar.java
++org/eclipse/jdt/internal/compiler/batch/ClasspathSourceJar.java
++org/eclipse/jdt/internal/compiler/batch/ClasspathDirectory.java
++org/eclipse/jdt/internal/compiler/ReadManager.java
++org/eclipse/jdt/internal/compiler/ICompilerRequestor.java
++org/eclipse/jdt/internal/compiler/ast/StringLiteral.java
++org/eclipse/jdt/internal/compiler/ast/ArrayInitializer.java
++org/eclipse/jdt/internal/compiler/ast/PostfixExpression.java
++org/eclipse/jdt/internal/compiler/ast/StringLiteralConcatenation.java
++org/eclipse/jdt/internal/compiler/ast/AssertStatement.java
++org/eclipse/jdt/internal/compiler/ast/TrueLiteral.java
++org/eclipse/jdt/internal/compiler/ast/JavadocImplicitTypeReference.java
++org/eclipse/jdt/internal/compiler/ast/Block.java
++org/eclipse/jdt/internal/compiler/ast/ASTNode.java
++org/eclipse/jdt/internal/compiler/ast/CompilationUnitDeclaration.java
++org/eclipse/jdt/internal/compiler/ast/UnionTypeReference.java
++org/eclipse/jdt/internal/compiler/ast/Reference.java
++org/eclipse/jdt/internal/compiler/ast/NameReference.java
++org/eclipse/jdt/internal/compiler/ast/Annotation.java
++org/eclipse/jdt/internal/compiler/ast/AbstractVariableDeclaration.java
++org/eclipse/jdt/internal/compiler/ast/BinaryExpression.java
++org/eclipse/jdt/internal/compiler/ast/Argument.java
++org/eclipse/jdt/internal/compiler/ast/JavadocMessageSend.java
++org/eclipse/jdt/internal/compiler/ast/LongLiteral.java
++org/eclipse/jdt/internal/compiler/ast/FieldReference.java
++org/eclipse/jdt/internal/compiler/ast/LabeledStatement.java
++org/eclipse/jdt/internal/compiler/ast/ArrayTypeReference.java
++org/eclipse/jdt/internal/compiler/ast/LocalDeclaration.java
++org/eclipse/jdt/internal/compiler/ast/ArrayQualifiedTypeReference.java
++org/eclipse/jdt/internal/compiler/ast/CastExpression.java
++org/eclipse/jdt/internal/compiler/ast/ParameterizedQualifiedTypeReference.java
++org/eclipse/jdt/internal/compiler/ast/NullLiteral.java
++org/eclipse/jdt/internal/compiler/ast/BreakStatement.java
++org/eclipse/jdt/internal/compiler/ast/MagicLiteral.java
++org/eclipse/jdt/internal/compiler/ast/ParameterizedSingleTypeReference.java
++org/eclipse/jdt/internal/compiler/ast/InstanceOfExpression.java
++org/eclipse/jdt/internal/compiler/ast/SubRoutineStatement.java
++org/eclipse/jdt/internal/compiler/ast/SingleMemberAnnotation.java
++org/eclipse/jdt/internal/compiler/ast/EmptyStatement.java
++org/eclipse/jdt/internal/compiler/ast/QualifiedThisReference.java
++org/eclipse/jdt/internal/compiler/ast/CompoundAssignment.java
++org/eclipse/jdt/internal/compiler/ast/MarkerAnnotation.java
++org/eclipse/jdt/internal/compiler/ast/MessageSend.java
++org/eclipse/jdt/internal/compiler/ast/QualifiedSuperReference.java
++org/eclipse/jdt/internal/compiler/ast/NormalAnnotation.java
++org/eclipse/jdt/internal/compiler/ast/Wildcard.java
++org/eclipse/jdt/internal/compiler/ast/QualifiedNameReference.java
++org/eclipse/jdt/internal/compiler/ast/CharLiteral.java
++org/eclipse/jdt/internal/compiler/ast/SingleNameReference.java
++org/eclipse/jdt/internal/compiler/ast/FieldDeclaration.java
++org/eclipse/jdt/internal/compiler/ast/ConditionalExpression.java
++org/eclipse/jdt/internal/compiler/ast/IntLiteral.java
++org/eclipse/jdt/internal/compiler/ast/TryStatement.java
++org/eclipse/jdt/internal/compiler/ast/IntLiteralMinValue.java
++org/eclipse/jdt/internal/compiler/ast/AllocationExpression.java
++org/eclipse/jdt/internal/compiler/ast/ImportReference.java
++org/eclipse/jdt/internal/compiler/ast/JavadocAllocationExpression.java
++org/eclipse/jdt/internal/compiler/ast/JavadocFieldReference.java
++org/eclipse/jdt/internal/compiler/ast/OR_OR_Expression.java
++org/eclipse/jdt/internal/compiler/ast/JavadocArrayQualifiedTypeReference.java
++org/eclipse/jdt/internal/compiler/ast/WhileStatement.java
++org/eclipse/jdt/internal/compiler/ast/ExtendedStringLiteral.java
++org/eclipse/jdt/internal/compiler/ast/MemberValuePair.java
++org/eclipse/jdt/internal/compiler/ast/UnaryExpression.java
++org/eclipse/jdt/internal/compiler/ast/JavadocReturnStatement.java
++org/eclipse/jdt/internal/compiler/ast/TypeReference.java
++org/eclipse/jdt/internal/compiler/ast/IfStatement.java
++org/eclipse/jdt/internal/compiler/ast/ReturnStatement.java
++org/eclipse/jdt/internal/compiler/ast/Javadoc.java
++org/eclipse/jdt/internal/compiler/ast/SwitchStatement.java
++org/eclipse/jdt/internal/compiler/ast/ClassLiteralAccess.java
++org/eclipse/jdt/internal/compiler/ast/SynchronizedStatement.java
++org/eclipse/jdt/internal/compiler/ast/AND_AND_Expression.java
++org/eclipse/jdt/internal/compiler/ast/ThisReference.java
++org/eclipse/jdt/internal/compiler/ast/DoubleLiteral.java
++org/eclipse/jdt/internal/compiler/ast/JavadocArgumentExpression.java
++org/eclipse/jdt/internal/compiler/ast/FloatLiteral.java
++org/eclipse/jdt/internal/compiler/ast/SingleTypeReference.java
++org/eclipse/jdt/internal/compiler/ast/Assignment.java
++org/eclipse/jdt/internal/compiler/ast/ArrayReference.java
++org/eclipse/jdt/internal/compiler/ast/DoStatement.java
++org/eclipse/jdt/internal/compiler/ast/TypeParameter.java
++org/eclipse/jdt/internal/compiler/ast/Expression.java
++org/eclipse/jdt/internal/compiler/ast/NumberLiteral.java
++org/eclipse/jdt/internal/compiler/ast/Clinit.java
++org/eclipse/jdt/internal/compiler/ast/PrefixExpression.java
++org/eclipse/jdt/internal/compiler/ast/JavadocArraySingleTypeReference.java
++org/eclipse/jdt/internal/compiler/ast/BranchStatement.java
++org/eclipse/jdt/internal/compiler/ast/EqualExpression.java
++org/eclipse/jdt/internal/compiler/ast/ExplicitConstructorCall.java
++org/eclipse/jdt/internal/compiler/ast/AnnotationMethodDeclaration.java
++org/eclipse/jdt/internal/compiler/ast/ForeachStatement.java
++org/eclipse/jdt/internal/compiler/ast/AbstractMethodDeclaration.java
++org/eclipse/jdt/internal/compiler/ast/Literal.java
++org/eclipse/jdt/internal/compiler/ast/CaseStatement.java
++org/eclipse/jdt/internal/compiler/ast/Initializer.java
++org/eclipse/jdt/internal/compiler/ast/OperatorIds.java
++org/eclipse/jdt/internal/compiler/ast/MethodDeclaration.java
++org/eclipse/jdt/internal/compiler/ast/LongLiteralMinValue.java
++org/eclipse/jdt/internal/compiler/ast/ArrayAllocationExpression.java
++org/eclipse/jdt/internal/compiler/ast/JavadocSingleTypeReference.java
++org/eclipse/jdt/internal/compiler/ast/SuperReference.java
++org/eclipse/jdt/internal/compiler/ast/Statement.java
++org/eclipse/jdt/internal/compiler/ast/JavadocQualifiedTypeReference.java
++org/eclipse/jdt/internal/compiler/ast/ThrowStatement.java
++org/eclipse/jdt/internal/compiler/ast/JavadocSingleNameReference.java
++org/eclipse/jdt/internal/compiler/ast/QualifiedTypeReference.java
++org/eclipse/jdt/internal/compiler/ast/TypeDeclaration.java
++org/eclipse/jdt/internal/compiler/ast/CombinedBinaryExpression.java
++org/eclipse/jdt/internal/compiler/ast/ContinueStatement.java
++org/eclipse/jdt/internal/compiler/ast/FakedTrackingVariable.java
++org/eclipse/jdt/internal/compiler/ast/QualifiedAllocationExpression.java
++org/eclipse/jdt/internal/compiler/ast/ConstructorDeclaration.java
++org/eclipse/jdt/internal/compiler/ast/ForStatement.java
++org/eclipse/jdt/internal/compiler/ast/FalseLiteral.java
++org/eclipse/jdt/internal/compiler/ast/OperatorExpression.java
++org/eclipse/jdt/internal/compiler/IErrorHandlingPolicy.java
++org/eclipse/jdt/internal/compiler/parser/JavadocParser.java
++org/eclipse/jdt/internal/compiler/parser/JavadocTagConstants.java
++org/eclipse/jdt/internal/compiler/parser/TerminalTokens.java
++org/eclipse/jdt/internal/compiler/parser/RecoveredMethod.java
++org/eclipse/jdt/internal/compiler/parser/Scanner.java
++org/eclipse/jdt/internal/compiler/parser/AbstractCommentParser.java
++org/eclipse/jdt/internal/compiler/parser/NLSTag.java
++org/eclipse/jdt/internal/compiler/parser/RecoveredBlock.java
++org/eclipse/jdt/internal/compiler/parser/RecoveryScannerData.java
++org/eclipse/jdt/internal/compiler/parser/RecoveredUnit.java
++org/eclipse/jdt/internal/compiler/parser/RecoveredElement.java
++org/eclipse/jdt/internal/compiler/parser/RecoveredAnnotation.java
++org/eclipse/jdt/internal/compiler/parser/ParserBasicInformation.java
++org/eclipse/jdt/internal/compiler/parser/Parser.java
++org/eclipse/jdt/internal/compiler/parser/RecoveryScanner.java
++org/eclipse/jdt/internal/compiler/parser/RecoveredField.java
++org/eclipse/jdt/internal/compiler/parser/RecoveredLocalVariable.java
++org/eclipse/jdt/internal/compiler/parser/diagnose/DiagnoseParser.java
++org/eclipse/jdt/internal/compiler/parser/diagnose/RangeUtil.java
++org/eclipse/jdt/internal/compiler/parser/diagnose/LexStream.java
++org/eclipse/jdt/internal/compiler/parser/RecoveredInitializer.java
++org/eclipse/jdt/internal/compiler/parser/RecoveredStatement.java
++org/eclipse/jdt/internal/compiler/parser/ScannerHelper.java
++org/eclipse/jdt/internal/compiler/parser/RecoveredImport.java
++org/eclipse/jdt/internal/compiler/parser/RecoveredType.java
++org/eclipse/jdt/internal/compiler/tool/Util.java
++org/eclipse/jdt/internal/compiler/tool/ArchiveFileObject.java
++org/eclipse/jdt/internal/compiler/tool/Options.java
++org/eclipse/jdt/internal/compiler/tool/EclipseFileManager.java
++org/eclipse/jdt/internal/compiler/tool/EclipseCompilerImpl.java
++org/eclipse/jdt/internal/compiler/tool/EclipseFileObject.java
++org/eclipse/jdt/internal/compiler/tool/EclipseCompiler.java
++org/eclipse/jdt/internal/compiler/tool/Archive.java
++org/eclipse/jdt/internal/compiler/classfmt/MethodInfo.java
++org/eclipse/jdt/internal/compiler/classfmt/ClassFileStruct.java
++org/eclipse/jdt/internal/compiler/classfmt/AnnotationMethodInfo.java
++org/eclipse/jdt/internal/compiler/classfmt/ElementValuePairInfo.java
++org/eclipse/jdt/internal/compiler/classfmt/ClassFormatException.java
++org/eclipse/jdt/internal/compiler/classfmt/MethodInfoWithParameterAnnotations.java
++org/eclipse/jdt/internal/compiler/classfmt/MethodInfoWithAnnotations.java
++org/eclipse/jdt/internal/compiler/classfmt/FieldInfo.java
++org/eclipse/jdt/internal/compiler/classfmt/FieldInfoWithAnnotation.java
++org/eclipse/jdt/internal/compiler/classfmt/ClassFileConstants.java
++org/eclipse/jdt/internal/compiler/classfmt/AnnotationMethodInfoWithAnnotations.java
++org/eclipse/jdt/internal/compiler/classfmt/AnnotationInfo.java
++org/eclipse/jdt/internal/compiler/classfmt/InnerClassInfo.java
++org/eclipse/jdt/internal/compiler/classfmt/ClassFileReader.java
++org/eclipse/jdt/internal/compiler/CompilationResult.java
++org/eclipse/jdt/internal/compiler/problem/AbortCompilation.java
++org/eclipse/jdt/internal/compiler/problem/ProblemHandler.java
++org/eclipse/jdt/internal/compiler/problem/AbortCompilationUnit.java
++org/eclipse/jdt/internal/compiler/problem/ProblemReporter.java
++org/eclipse/jdt/internal/compiler/problem/DefaultProblemFactory.java
++org/eclipse/jdt/internal/compiler/problem/AbortType.java
++org/eclipse/jdt/internal/compiler/problem/DefaultProblem.java
++org/eclipse/jdt/internal/compiler/problem/AbortMethod.java
++org/eclipse/jdt/internal/compiler/problem/ShouldNotImplement.java
++org/eclipse/jdt/internal/compiler/problem/ProblemSeverities.java
++org/eclipse/jdt/internal/compiler/codegen/IntegerCache.java
++org/eclipse/jdt/internal/compiler/codegen/Opcodes.java
++org/eclipse/jdt/internal/compiler/codegen/MultiCatchExceptionLabel.java
++org/eclipse/jdt/internal/compiler/codegen/StackMapFrame.java
++org/eclipse/jdt/internal/compiler/codegen/VerificationTypeInfo.java
++org/eclipse/jdt/internal/compiler/codegen/DoubleCache.java
++org/eclipse/jdt/internal/compiler/codegen/FloatCache.java
++org/eclipse/jdt/internal/compiler/codegen/CharArrayCache.java
++org/eclipse/jdt/internal/compiler/codegen/ObjectCache.java
++org/eclipse/jdt/internal/compiler/codegen/LongCache.java
++org/eclipse/jdt/internal/compiler/codegen/ConstantPool.java
++org/eclipse/jdt/internal/compiler/codegen/CodeStream.java
++org/eclipse/jdt/internal/compiler/codegen/StackMapFrameCodeStream.java
++org/eclipse/jdt/internal/compiler/codegen/ExceptionLabel.java
++org/eclipse/jdt/internal/compiler/codegen/BranchLabel.java
++org/eclipse/jdt/internal/compiler/codegen/AttributeNamesConstants.java
++org/eclipse/jdt/internal/compiler/codegen/CaseLabel.java
++org/eclipse/jdt/internal/compiler/codegen/CachedIndexEntry.java
++org/eclipse/jdt/internal/compiler/codegen/Label.java
++org/eclipse/jdt/internal/compiler/IDebugRequestor.java
++org/eclipse/jdt/internal/compiler/ClassFile.java
++org/eclipse/jdt/internal/compiler/env/IBinaryField.java
++org/eclipse/jdt/internal/compiler/env/ISourceMethod.java
++org/eclipse/jdt/internal/compiler/env/NameEnvironmentAnswer.java
++org/eclipse/jdt/internal/compiler/env/ISourceImport.java
++org/eclipse/jdt/internal/compiler/env/IBinaryNestedType.java
++org/eclipse/jdt/internal/compiler/env/IDependent.java
++org/eclipse/jdt/internal/compiler/env/ClassSignature.java
++org/eclipse/jdt/internal/compiler/env/ICompilationUnit.java
++org/eclipse/jdt/internal/compiler/env/IGenericMethod.java
++org/eclipse/jdt/internal/compiler/env/AccessRestriction.java
++org/eclipse/jdt/internal/compiler/env/ISourceField.java
++org/eclipse/jdt/internal/compiler/env/IBinaryMethod.java
++org/eclipse/jdt/internal/compiler/env/ISourceType.java
++org/eclipse/jdt/internal/compiler/env/IGenericField.java
++org/eclipse/jdt/internal/compiler/env/AccessRule.java
++org/eclipse/jdt/internal/compiler/env/IGenericType.java
++org/eclipse/jdt/internal/compiler/env/IBinaryAnnotation.java
++org/eclipse/jdt/internal/compiler/env/EnumConstantSignature.java
++org/eclipse/jdt/internal/compiler/env/IBinaryElementValuePair.java
++org/eclipse/jdt/internal/compiler/env/AccessRuleSet.java
++org/eclipse/jdt/internal/compiler/env/IBinaryType.java
++org/eclipse/jdt/internal/compiler/env/INameEnvironment.java
++org/eclipse/jdt/internal/compiler/ClassFilePool.java
++org/eclipse/jdt/internal/compiler/impl/ByteConstant.java
++org/eclipse/jdt/internal/compiler/impl/CompilerOptions.java
++org/eclipse/jdt/internal/compiler/impl/CompilerStats.java
++org/eclipse/jdt/internal/compiler/impl/BooleanConstant.java
++org/eclipse/jdt/internal/compiler/impl/ShortConstant.java
++org/eclipse/jdt/internal/compiler/impl/StringConstant.java
++org/eclipse/jdt/internal/compiler/impl/IntConstant.java
++org/eclipse/jdt/internal/compiler/impl/DoubleConstant.java
++org/eclipse/jdt/internal/compiler/impl/Constant.java
++org/eclipse/jdt/internal/compiler/impl/ITypeRequestor.java
++org/eclipse/jdt/internal/compiler/impl/ReferenceContext.java
++org/eclipse/jdt/internal/compiler/impl/CharConstant.java
++org/eclipse/jdt/internal/compiler/impl/IrritantSet.java
++org/eclipse/jdt/internal/compiler/impl/FloatConstant.java
++org/eclipse/jdt/internal/compiler/impl/LongConstant.java
++org/eclipse/jdt/internal/compiler/lookup/UnresolvedAnnotationBinding.java
++org/eclipse/jdt/internal/compiler/lookup/MethodVerifier15.java
++org/eclipse/jdt/internal/compiler/lookup/ProblemPackageBinding.java
++org/eclipse/jdt/internal/compiler/lookup/SignatureWrapper.java
++org/eclipse/jdt/internal/compiler/lookup/ProblemFieldBinding.java
++org/eclipse/jdt/internal/compiler/lookup/MemberTypeBinding.java
++org/eclipse/jdt/internal/compiler/lookup/SourceTypeBinding.java
++org/eclipse/jdt/internal/compiler/lookup/MethodScope.java
++org/eclipse/jdt/internal/compiler/lookup/BinaryTypeBinding.java
++org/eclipse/jdt/internal/compiler/lookup/SyntheticArgumentBinding.java
++org/eclipse/jdt/internal/compiler/lookup/ClassScope.java
++org/eclipse/jdt/internal/compiler/lookup/CatchParameterBinding.java
++org/eclipse/jdt/internal/compiler/lookup/MethodBinding.java
++org/eclipse/jdt/internal/compiler/lookup/Scope.java
++org/eclipse/jdt/internal/compiler/lookup/PackageBinding.java
++org/eclipse/jdt/internal/compiler/lookup/ProblemReasons.java
++org/eclipse/jdt/internal/compiler/lookup/TypeConstants.java
++org/eclipse/jdt/internal/compiler/lookup/InferenceContext.java
++org/eclipse/jdt/internal/compiler/lookup/ParameterizedMethodBinding.java
++org/eclipse/jdt/internal/compiler/lookup/ParameterizedGenericMethodBinding.java
++org/eclipse/jdt/internal/compiler/lookup/WildcardBinding.java
++org/eclipse/jdt/internal/compiler/lookup/FieldBinding.java
++org/eclipse/jdt/internal/compiler/lookup/BaseTypeBinding.java
++org/eclipse/jdt/internal/compiler/lookup/ExtraCompilerModifiers.java
++org/eclipse/jdt/internal/compiler/lookup/InnerEmulationDependency.java
++org/eclipse/jdt/internal/compiler/lookup/CompilationUnitScope.java
++org/eclipse/jdt/internal/compiler/lookup/RawTypeBinding.java
++org/eclipse/jdt/internal/compiler/lookup/ProblemReferenceBinding.java
++org/eclipse/jdt/internal/compiler/lookup/InvocationSite.java
++org/eclipse/jdt/internal/compiler/lookup/ParameterizedFieldBinding.java
++org/eclipse/jdt/internal/compiler/lookup/LocalTypeBinding.java
++org/eclipse/jdt/internal/compiler/lookup/TypeIds.java
++org/eclipse/jdt/internal/compiler/lookup/VariableBinding.java
++org/eclipse/jdt/internal/compiler/lookup/PolymorphicMethodBinding.java
++org/eclipse/jdt/internal/compiler/lookup/ImportBinding.java
++org/eclipse/jdt/internal/compiler/lookup/LocalVariableBinding.java
++org/eclipse/jdt/internal/compiler/lookup/Substitution.java
++org/eclipse/jdt/internal/compiler/lookup/TypeBinding.java
++org/eclipse/jdt/internal/compiler/lookup/MostSpecificExceptionMethodBinding.java
++org/eclipse/jdt/internal/compiler/lookup/ProblemBinding.java
++org/eclipse/jdt/internal/compiler/lookup/TagBits.java
++org/eclipse/jdt/internal/compiler/lookup/MissingTypeBinding.java
++org/eclipse/jdt/internal/compiler/lookup/AnnotationHolder.java
++org/eclipse/jdt/internal/compiler/lookup/BlockScope.java
++org/eclipse/jdt/internal/compiler/lookup/ImportConflictBinding.java
++org/eclipse/jdt/internal/compiler/lookup/SourceTypeCollisionException.java
++org/eclipse/jdt/internal/compiler/lookup/SyntheticMethodBinding.java
++org/eclipse/jdt/internal/compiler/lookup/UnresolvedReferenceBinding.java
++org/eclipse/jdt/internal/compiler/lookup/AptSourceLocalVariableBinding.java
++org/eclipse/jdt/internal/compiler/lookup/NestedTypeBinding.java
++org/eclipse/jdt/internal/compiler/lookup/ProblemMethodBinding.java
++org/eclipse/jdt/internal/compiler/lookup/AnnotationBinding.java
++org/eclipse/jdt/internal/compiler/lookup/LookupEnvironment.java
++org/eclipse/jdt/internal/compiler/lookup/ElementValuePair.java
++org/eclipse/jdt/internal/compiler/lookup/ReferenceBinding.java
++org/eclipse/jdt/internal/compiler/lookup/SyntheticFieldBinding.java
++org/eclipse/jdt/internal/compiler/lookup/TypeVariableBinding.java
++org/eclipse/jdt/internal/compiler/lookup/CaptureBinding.java
++org/eclipse/jdt/internal/compiler/lookup/ParameterizedTypeBinding.java
++org/eclipse/jdt/internal/compiler/lookup/ArrayBinding.java
++org/eclipse/jdt/internal/compiler/lookup/Binding.java
++org/eclipse/jdt/internal/compiler/lookup/MethodVerifier.java
++org/eclipse/jdt/internal/compiler/lookup/AptBinaryLocalVariableBinding.java
++org/eclipse/jdt/internal/compiler/Compiler.java
++org/eclipse/jdt/internal/compiler/AbstractAnnotationProcessorManager.java
++org/eclipse/jdt/core/compiler/batch/BatchCompiler.java
++org/eclipse/jdt/core/compiler/InvalidInputException.java
++org/eclipse/jdt/core/compiler/CharOperation.java
++org/eclipse/jdt/core/compiler/IProblem.java
++org/eclipse/jdt/core/compiler/CategorizedProblem.java
++org/eclipse/jdt/core/compiler/CompilationProgress.java
+-- 
+2.56.1
+
diff --git a/pkgs/development/compilers/openjdk/bootstrap/2-prejdk/0002-ecj4-manifest.patch b/pkgs/development/compilers/openjdk/bootstrap/2-prejdk/0002-ecj4-manifest.patch
new file mode 100644
index 000000000000..04495ac4fbc5
--- /dev/null
+++ b/pkgs/development/compilers/openjdk/bootstrap/2-prejdk/0002-ecj4-manifest.patch
@@ -0,0 +1,21 @@
+From 1e3789d7890889500ae68bb949f7e415f6df755b Mon Sep 17 00:00:00 2001
+From: airone01 <airone01@proton.me>
+Date: Thu, 10 Dec 2026 17:26:12 +0100
+Subject: [PATCH 2/2] ecj4: manifest
+
+---
+ manifest | 2 ++
+ 1 file changed, 2 insertions(+)
+ create mode 100644 manifest
+
+diff --git a/manifest b/manifest
+new file mode 100644
+index 0000000..94608db
+--- /dev/null
++++ b/manifest
+@@ -0,0 +1,2 @@
++Manifest-Version: 1.0
++Main-Class: org.eclipse.jdt.internal.compiler.batch.Main
+-- 
+2.56.1
+
diff --git a/pkgs/development/compilers/openjdk/bootstrap/2-prejdk/classpath-devel.nix b/pkgs/development/compilers/openjdk/bootstrap/2-prejdk/classpath-devel.nix
new file mode 100644
index 000000000000..1d614791848d
--- /dev/null
+++ b/pkgs/development/compilers/openjdk/bootstrap/2-prejdk/classpath-devel.nix
@@ -0,0 +1,71 @@
+{
+  autoreconfHook,
+  classpath,
+  classpath-bootstrap,
+  ecj-bootstrap,
+  ecj-javac-wrapper,
+  fetchgit,
+  fetchGuixPatch,
+  gettext,
+  jamvm-1-bootstrap,
+  lib,
+  libtool,
+  texinfo,
+}:
+let
+  srcRev = "e7c13ee0cf2005206fbec0eca677f8cf66d5a103";
+in
+classpath-bootstrap.overrideAttrs (oldAttrs: {
+  version = "0.99-unstable-e7c13ee";
+  src = fetchgit {
+    url = "https://git.savannah.gnu.org/git/classpath.git";
+    rev = srcRev;
+    hash = "sha256-hEdXkMAcQDGK7uylusK48xk2Z1Ai6PFuFWJwbg7nWew=";
+  };
+
+  patches = [
+    (fetchGuixPatch "classpath-aarch64-support.patch" "0m5ashj8lqhwpswabbi1yawh7vvbaxdg5dnm9p8r4m3bcsws1rq2")
+  ];
+
+  postPatch = ''
+    # ECJ 3.2.2 rejects @Override on interface methods
+    find java -name "*.java" -exec sed -i 's/@Override//g' {} +
+  '';
+
+  nativeBuildInputs = oldAttrs.nativeBuildInputs ++ [
+    autoreconfHook
+    gettext
+    libtool
+    texinfo
+  ];
+
+  env = oldAttrs.env // {
+    JAVAC = lib.getExe ecj-javac-wrapper;
+    JAVA = lib.getExe jamvm-1-bootstrap;
+    GCJ_JAVAC_TRUE = "no";
+    ac_cv_prog_java_works = "yes";
+  };
+
+  configureFlags = [
+    "--with-ecj-jar=${ecj-bootstrap}/share/java/ecj-bootstrap.jar"
+    "--with-javac=${lib.getExe ecj-javac-wrapper}"
+    "--with-javah=${lib.getExe' classpath "gjavah"}"
+    # Most features are not needed for bootstrapping
+    "--disable-gtk-peer"
+    "--disable-gconf-peer"
+    "--disable-plugin"
+    "--disable-Werror"
+    "--disable-alsa"
+    "--disable-gmp"
+    "--disable-dssi"
+    "--disable-gjdoc"
+  ];
+
+  preBuild = ''
+    makeFlagsArray+=("JAVAC_MEM_OPT=-J-Xms512M -J-Xmx768M")
+  '';
+
+  postInstall = (oldAttrs.postInstall or "") + ''
+    make install-data
+  '';
+})
diff --git a/pkgs/development/compilers/openjdk/bootstrap/2-prejdk/classpath.nix b/pkgs/development/compilers/openjdk/bootstrap/2-prejdk/classpath.nix
new file mode 100644
index 000000000000..bcedbe8a4701
--- /dev/null
+++ b/pkgs/development/compilers/openjdk/bootstrap/2-prejdk/classpath.nix
@@ -0,0 +1,42 @@
+{
+  classpath-bootstrap,
+  ecj-bootstrap,
+  ecj-javac-wrapper,
+  fetchGuixPatch,
+  fetchurl,
+  jamvm-1-bootstrap,
+  lib,
+}:
+classpath-bootstrap.overrideAttrs (oldAttrs: {
+  version = "0.99";
+  src = fetchurl {
+    url = "mirror://gnu/classpath/classpath-0.99.tar.gz";
+    sha256 = "1j7cby4k66f1nvckm48xcmh352b1d1b33qk7l6hi7dp9i9zjjagr";
+  };
+
+  patches = [
+    # Classpath patches from Guix
+    # https://codeberg.org/guix/guix/src/commit/fccd7554669ed49178948c75b9e5bbdc8d7265ad/gnu/packages/patches/
+    (fetchGuixPatch "classpath-aarch64-support.patch" "0m5ashj8lqhwpswabbi1yawh7vvbaxdg5dnm9p8r4m3bcsws1rq2")
+  ];
+
+  env = oldAttrs.env // {
+    JAVAC = lib.getExe ecj-javac-wrapper;
+    JAVA = lib.getExe jamvm-1-bootstrap;
+    GCJ_JAVAC_TRUE = "no";
+    ac_cv_prog_java_works = "yes";
+  };
+
+  configureFlags = [
+    "--with-ecj-jar=${ecj-bootstrap}/share/java/ecj-bootstrap.jar"
+    # Most features are not needed for bootstrapping
+    "--disable-gtk-peer"
+    "--disable-gconf-peer"
+    "--disable-plugin"
+    "--disable-Werror"
+    "--disable-alsa"
+    "--disable-gmp"
+    "--disable-dssi"
+    "--disable-gjdoc"
+  ];
+})
diff --git a/pkgs/development/compilers/openjdk/bootstrap/2-prejdk/ecj4-bootstrap.nix b/pkgs/development/compilers/openjdk/bootstrap/2-prejdk/ecj4-bootstrap.nix
new file mode 100644
index 000000000000..bb3a10c895a1
--- /dev/null
+++ b/pkgs/development/compilers/openjdk/bootstrap/2-prejdk/ecj4-bootstrap.nix
@@ -0,0 +1,73 @@
+{
+  ant-bootstrap,
+  ecj-javac-wrapper-final,
+  fastjar,
+  fetchurl,
+  jamvm,
+  lib,
+  stdenvNoCC,
+  stripJavaArchivesHook,
+  unzip,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "ecj4";
+  version = "4.2.1";
+
+  src = fetchurl {
+    url = "http://archive.eclipse.org/eclipse/downloads/drops4/R-${finalAttrs.version}-201209141800/ecjsrc-${finalAttrs.version}.jar";
+    sha256 = "1x281p87m14zylvinkiz6gc23ss7pzlx419qjbql11jriwav4qfj";
+  };
+
+  unpackCmd = "unzip -qq $curSrc -d src";
+  sourceRoot = "src";
+
+  nativeBuildInputs = [
+    unzip
+    fastjar
+    ecj-javac-wrapper-final
+    stripJavaArchivesHook
+  ];
+
+  patches = [
+    # `find org -type f -name '*.java'`
+    ./0001-ecj4-sources.patch
+    ./0002-ecj4-manifest.patch
+  ];
+
+  postPatch = ''
+    # Overrides are not supported by the bootstrap JDK
+    find . -type f -name '*.java' -exec sed -i 's/@Override//g' {} +
+    # Need Ant classes we can't compile yet and aren't needed here
+    rm org/eclipse/jdt/core/JDTCompilerAdapter.java
+    rm -r org/eclipse/jdt/internal/antadapter
+  '';
+
+  dontConfigure = true;
+
+  buildPhase = ''
+    runHook preBuild
+
+    export CLASSPATH="${jamvm}/lib/rt.jar:${ant-bootstrap}/lib/ant.jar:${ant-bootstrap}/lib/ant-launcher.jar"
+    javac @sources.txt
+    find . -type f -name '*.java' -delete
+    rm -rf META-INF sources.txt
+    fastjar cfm ecj-bootstrap.jar manifest org
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 ecj-bootstrap.jar -t $out/share/java
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Eclipse Java compiler";
+    homepage = "https://projects.eclipse.org/projects/eclipse.jdt";
+    license = lib.licenses.epl10;
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/development/compilers/openjdk/bootstrap/2-prejdk/jamvm.nix b/pkgs/development/compilers/openjdk/bootstrap/2-prejdk/jamvm.nix
new file mode 100644
index 000000000000..7cc64a9f0701
--- /dev/null
+++ b/pkgs/development/compilers/openjdk/bootstrap/2-prejdk/jamvm.nix
@@ -0,0 +1,54 @@
+{
+  autoreconfHook,
+  classpath-devel,
+  ecj-javac-wrapper,
+  fetchurl,
+  fetchGuixPatch,
+  jamvm-1-bootstrap,
+  lib,
+  libffi,
+  stdenv,
+  strip-nondeterminism,
+  zip,
+  zlib,
+}:
+jamvm-1-bootstrap.overrideAttrs (
+  finalAttrs: _: {
+    version = "2.0.0";
+
+    src = fetchurl {
+      url = "mirror://sourceforge/jamvm/jamvm/JamVM%20${finalAttrs.version}/jamvm-${finalAttrs.version}.tar.gz";
+      sha256 = "1nl0zxz8y5x8gwsrm7n32bry4dx8x70p8z3s9jbdvs8avyb8whkn";
+    };
+
+    patches = [
+      (fetchGuixPatch "jamvm-2.0.0-disable-branch-patching.patch" "sha256-FWlBu1GccA2DGAhXfGesc63DQaF33bACBHeUr3ww5/Q=")
+      (fetchGuixPatch "jamvm-2.0.0-opcode-guard.patch" "sha256-1QEYxmX85d2xqz+60Ys0C91B9vpiyVceD5lIe0Qe4Ms=")
+      (fetchGuixPatch "jamvm-2.0.0-aarch64-support.patch" "sha256-nrad4KuP9zMSya6FX5SdxqThS4xMFKWDf2N0R/0R3mM=")
+    ];
+
+    postPatch = ''
+      # Opaque classes
+      rm -v src/classlib/gnuclasspath/lib/classes.zip
+    '';
+
+    nativeBuildInputs = [
+      ecj-javac-wrapper
+      strip-nondeterminism
+      zip
+    ]
+    ++ lib.optional stdenv.hostPlatform.isAarch64 autoreconfHook;
+    buildInputs = [
+      classpath-devel
+      libffi
+      zlib
+    ];
+
+    configureFlags = [
+      "--with-classpath-install-dir=${classpath-devel}"
+      "--disable-int-caching"
+      "--enable-runtime-reloc-checks"
+      "--enable-ffi"
+    ];
+  }
+)
diff --git a/pkgs/development/compilers/openjdk/bootstrap/3-jdk/icedtea-7.nix b/pkgs/development/compilers/openjdk/bootstrap/3-jdk/icedtea-7.nix
new file mode 100644
index 000000000000..c508c018a431
--- /dev/null
+++ b/pkgs/development/compilers/openjdk/bootstrap/3-jdk/icedtea-7.nix
@@ -0,0 +1,336 @@
+{
+  lib,
+  fetchGuixPatch,
+  fetchurl,
+  gcc13Stdenv,
+  symlinkJoin,
+  # Bootstrap chain
+  ant-bootstrap,
+  classpath-devel,
+  ecj4-javac-wrapper,
+  jamvm-with-ecj4,
+  # Build tools
+  bash,
+  binutils-unwrapped,
+  coreutils,
+  cpio,
+  diffutils,
+  fastjar,
+  file,
+  findutils,
+  gawk,
+  gnugrep,
+  gnused,
+  gnutar,
+  libxslt,
+  perl,
+  pkg-config,
+  procps,
+  unzip,
+  which,
+  zip,
+  # Libraries
+  alsa-lib,
+  cups,
+  fontconfig,
+  freetype,
+  giflib,
+  glib,
+  krb5,
+  lcms2,
+  libjpeg,
+  libpng,
+  libx11,
+  libxcomposite,
+  libxext,
+  libxi,
+  libxinerama,
+  libxrender,
+  libxt,
+  libxtst,
+  nspr,
+  nss,
+  pcsclite,
+  zlib,
+  # Accepted so this can be openjdk8's jdk-bootstrap, whose generic.nix calls
+  # `.override { gtkSupport; regenerateCacerts; }`. Neither applies here.
+  gtkSupport ? false,
+  regenerateCacerts ? false,
+}:
+let
+  # GCC 14 miscompiles langtools
+  # java.lang.AbstractMethodError: java.lang.Throwable.toString()
+  stdenv = gcc13Stdenv;
+
+  version = "2.6.13";
+
+  # OpenJDK component tarballs
+  drop =
+    name: sha256:
+    fetchurl {
+      name = "icedtea7-${version}-${name}.tar.bz2";
+      url = "http://icedtea.classpath.org/download/drops/icedtea7/${version}/${name}.tar.bz2";
+      inherit sha256;
+    };
+  drops = {
+    corba = drop "corba" "050gv2jbg1pi6qkn8w18bwpbklfa5b0kymjvan9pncddbj8m84fz";
+    jaxp = drop "jaxp" "1k6yldwnxfzdg5926r1nlfv8d1r1j7rlp2nkz6gqh05vgyamnfhl";
+    jaxws = drop "jaxws" "110j7jlz47x2gg6f7653x12mssan5kvj9l9h1m1c8c92drfxbqyk";
+    jdk = drop "jdk" "0d1mca38ksxvdskp9im3pp7fdijhj1n3lwq9w13r9s4v3qyskgdd";
+    langtools = drop "langtools" "0nq5236fzxn3p6x8cgncl56mzcmsj07q9gymysnws4c8byc6n0qj";
+    hotspot = drop "hotspot" "17bdv39n4lh8l5737c96f3xgamx4y305m067p01cywgp7zaddqws";
+  };
+  openjdkSrc = drop "openjdk" "0l34ikyf62hbzlf9032alzkkqvf7bpmckz4gvirvph755w7gka8l";
+
+  # Applied with -p1 from the root of the named drop
+  dropPatches = {
+    jdk = [
+      (fetchGuixPatch "jdk-currency-time-bomb.patch" "sha256-rj26N/PcwFQPqyX1x2dodYszY8A6vACSgmLZTwRo+mo=")
+    ];
+    hotspot = [
+      (fetchGuixPatch "icedtea-7-hotspot-aarch64-use-c++98.patch" "sha256-UqyOgUC0UoWx7piiAug1YfbV3tBPqr8V+OqIydNvKY8=")
+      (fetchGuixPatch "icedtea-7-hotspot-pointer-comparison.patch" "sha256-fID5U3N/T4nkIEhplQTf9JYfPoUsWTJd+6ngsrt16cs=")
+    ];
+  };
+
+  # OpenJDK makefiles look up tools as $(UNIXCOMMAND_PATH)foo and
+  # $(USRBIN_PATH)foo (/bin/ and /usr/bin/ by default).
+  # These both point at one directory holding everything they need, rather than
+  # patching each tool.
+  buildTools = symlinkJoin {
+    name = "icedtea-build-tools";
+    paths = [
+      bash
+      binutils-unwrapped
+      coreutils
+      cpio
+      diffutils
+      file
+      findutils
+      gawk
+      gnugrep
+      gnused
+      gnutar
+      unzip
+      which
+      zip
+      (lib.getBin stdenv.cc.libc) # ldd
+    ];
+  };
+
+  arch =
+    {
+      x86_64-linux = "amd64";
+      i686-linux = "i386";
+      aarch64-linux = "aarch64";
+      powerpc64le-linux = "ppc64le";
+    }
+    .${stdenv.hostPlatform.system}
+      or (throw "icedtea-7: unsupported system ${stdenv.hostPlatform.system}");
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "icedtea";
+  inherit version;
+
+  src = fetchurl {
+    url = "http://icedtea.wildebeest.org/download/source/icedtea-${version}.tar.xz";
+    sha256 = "1w331rdqx1dcx2xb0fmjmrkdc71xqn20fxsgw8by4xhiblh88khh";
+  };
+
+  postUnpack = ''
+    mkdir "$sourceRoot/openjdk.src"
+    tar xf ${openjdkSrc} -C "$sourceRoot/openjdk.src" --strip-components=1
+    ${lib.concatMapAttrsStringSep "\n" (name: tarball: ''
+      mkdir "$sourceRoot/openjdk.src/${name}"
+      tar xf ${tarball} -C "$sourceRoot/openjdk.src/${name}" --strip-components=1
+    '') drops}
+  '';
+
+  # All those substituteInPlace calls could probably be patches.
+  postPatch = ''
+    ${lib.concatMapAttrsStringSep "\n" (
+      name: patches: lib.concatMapStringsSep "\n" (p: "patch -p1 -d openjdk.src/${name} < ${p}") patches
+    ) dropPatches}
+
+    # Avoid build host info leakage
+    substituteInPlace Makefile.in \
+      --replace-fail 'DISTRIBUTION_ID="$(DIST_ID)"' 'DISTRIBUTION_ID="\"nixpkgs\""'
+
+    # GNU Classpath has no rt.jar, but JamVM ships glibj.zip as one
+    substituteInPlace Makefile.in \
+      --replace-fail '$(SYSTEM_JDK_DIR)/jre/lib/rt.jar' '${jamvm-with-ecj4}/lib/rt.jar'
+
+    # Bitrot
+    substituteInPlace patches/boot/revert-6973616.patch openjdk.src/jdk/make/common/shared/Defs-versions.gmk \
+      --replace-fail "REQUIRED_FREETYPE_VERSION = 2.2.1" "REQUIRED_FREETYPE_VERSION = 2.10.1"
+    substituteInPlace configure openjdk.src/jdk/src/solaris/native/sun/nio/fs/LinuxNativeDispatcher.c \
+      --replace-fail "attr/xattr.h" "sys/xattr.h"
+    substituteInPlace openjdk.src/jdk/src/solaris/native/java/net/PlainSocketImpl.c \
+      openjdk.src/jdk/src/solaris/native/java/net/PlainDatagramSocketImpl.c \
+      --replace-fail "#include <sys/sysctl.h>" "#include <linux/sysctl.h>"
+    substituteInPlace openjdk.src/jdk/make/common/Defs-linux.gmk \
+      --replace-fail "CFLAGS_COMMON   = -fno-strict-aliasing" \
+      "CFLAGS_COMMON   = -fno-strict-aliasing -fcommon -Wno-error=implicit-function-declaration -Wno-error=implicit-int -Wno-error=incompatible-pointer-types -Wno-error=int-conversion"
+
+    # GCC miscompiles jsum() in dump.cpp ("31 * h" ends up 0x8000000000000000)
+    substituteInPlace openjdk.src/hotspot/make/linux/makefiles/gcc.make \
+      --replace-fail "OPT_CFLAGS/NOOPT=-O0" $'OPT_CFLAGS/NOOPT=-O0\nOPT_CFLAGS/dump.o += -O0'
+
+    # Hard-coded paths
+    substituteInPlace openjdk.src/jdk/make/common/shared/Defs-utils.gmk \
+      openjdk.src/corba/make/common/shared/Defs-utils.gmk \
+      --replace-fail "ECHO           = /bin/echo -e" "ECHO           = ${coreutils}/bin/echo -e"
+    substituteInPlace openjdk.src/jdk/make/common/shared/Sanity.gmk \
+      --replace-fail "ALSA_INCLUDE=/usr/include/alsa/version.h" "ALSA_INCLUDE=${lib.getDev alsa-lib}/include/alsa/version.h"
+    substituteInPlace openjdk.src/jdk/make/sun/awt/mawt.gmk \
+      --replace-fail '$(firstword $(wildcard $(OPENWIN_HOME)/include/X11/extensions) \' \
+      '${lib.getDev libxrender}/include/X11/extensions -I${lib.getDev libxtst}/include/X11/extensions -I${lib.getDev libxinerama}/include/X11/extensions \' \
+      --replace-fail '$(wildcard /usr/include/X11/extensions))' ""
+  '';
+
+  nativeBuildInputs = [
+    ant-bootstrap
+    classpath-devel # gjavah, gjar
+    cpio
+    ecj4-javac-wrapper
+    fastjar # only for configure, build uses gjar
+    file
+    jamvm-with-ecj4
+    libxslt # xsltproc
+    perl
+    pkg-config
+    procps # free
+    unzip
+    which
+    zip
+  ];
+
+  buildInputs = [
+    alsa-lib
+    cups
+    fontconfig
+    freetype
+    giflib
+    glib # GIO
+    krb5
+    lcms2
+    libjpeg
+    libpng
+    libx11
+    libxcomposite
+    libxext
+    libxi
+    libxinerama
+    libxrender
+    libxt
+    libxtst
+    nspr
+    nss
+    pcsclite
+    zlib
+  ];
+
+  # Ensures Classpath's tools.zip classes are found next to rt.jar
+  preConfigure = ''
+    export CLASSPATH=${jamvm-with-ecj4}/lib/rt.jar:${classpath-devel}/share/classpath/tools.zip
+    export JAVACFLAGS="-cp $CLASSPATH"
+    configureFlagsArray+=("--with-parallel-jobs=$NIX_BUILD_CORES")
+  '';
+
+  configureFlags = [
+    "--disable-system-sctp"
+    "--enable-system-pcsc"
+    "--enable-system-lcms"
+    # gtk2 is marked broken
+    # the GTK look and feel dlopen()s it instead
+    "--disable-system-gtk"
+    "--enable-bootstrap"
+    "--enable-nss"
+    "--without-rhino"
+    "--disable-docs"
+    "--disable-downloading"
+    "--disable-tests"
+    "--with-openjdk-src-dir=./openjdk.src"
+    "--with-ecj=${lib.getExe ecj4-javac-wrapper}"
+    "--with-jdk-home=${classpath-devel}"
+    "--with-java=${lib.getExe jamvm-with-ecj4}"
+    "--with-jar=${classpath-devel}/bin/gjar"
+  ];
+
+  env = {
+    ALT_UNIXCOMMAND_PATH = "${buildTools}/bin";
+    ALT_USRBIN_PATH = "${buildTools}/bin";
+    ALT_DEVTOOLS_PATH = "${buildTools}/bin";
+    ALT_COMPILER_PATH = "${stdenv.cc}/bin";
+    ALT_OBJCOPY = "${binutils-unwrapped}/bin/objcopy";
+    ALT_CUPS_HEADERS_PATH = "${lib.getDev cups}/include";
+    ALT_FREETYPE_HEADERS_PATH = "${lib.getDev freetype}/include";
+    ALT_FREETYPE_LIB_PATH = "${lib.getLib freetype}/lib";
+    # Allow building on any kernel version
+    DISABLE_HOTSPOT_OS_VERSION_CHECK = "ok";
+    # configure insists on wget even with --disable-downloading; nothing runs it
+    WGET = "${coreutils}/bin/false";
+    NIX_CFLAGS_COMPILE = lib.concatMapStringsSep " " (p: "-I${lib.getDev p}/include/X11/extensions") [
+      libxcomposite
+      libxrender
+      libxtst
+      libxinerama
+    ];
+  };
+
+  # Native jre/lib libs carry full debug info that references the whole build
+  # closure.
+  # stdenv only strips lib/ and bin/
+  stripDebugList = [
+    "bin"
+    "lib"
+    "jre/bin"
+    "jre/lib"
+  ];
+
+  enableParallelBuilding = false; # IcedTea has its own parallelism
+  # Should not be enabled. Causes many known failures with hotspot and langtool
+  doCheck = false;
+
+  installPhase = ''
+    runHook preInstall
+
+    cp -r openjdk.build/j2sdk-image $out
+    # Libs in lib/<arch> link to libjvm.so, which lives in server/
+    ln -s server/libjvm.so $out/jre/lib/${arch}/libjvm.so
+    # Not needed to bootstrap, and their unstripped libs reference GCC and glibc-dev
+    rm -r $out/demo $out/sample
+
+    runHook postInstall
+  '';
+
+  # libj2krb5.so gets JamVM's lib/ (which also has a libjvm.so) in its RPATH
+  # from the build environment; point it at our own libjvm.so instead
+  postFixup = ''
+    lib=$out/jre/lib/${arch}/libj2krb5.so
+    patchelf --set-rpath "$(patchelf --print-rpath "$lib" | sed 's|${jamvm-with-ecj4}/lib|$ORIGIN|')" "$lib"
+  '';
+
+  # The bootstrap JVM and class library must not leak into the result
+  disallowedReferences = [
+    classpath-devel
+    ecj4-javac-wrapper
+    jamvm-with-ecj4
+  ];
+
+  passthru.home = finalAttrs.finalPackage;
+
+  meta = {
+    description = "OpenJDK 7 built with the IcedTea build harness";
+    homepage = "https://icedtea.classpath.org";
+    license = lib.licenses.gpl2Classpath;
+    maintainers = [ ];
+    platforms = lib.attrNames {
+      x86_64-linux = null;
+      i686-linux = null;
+      aarch64-linux = null;
+      powerpc64le-linux = null;
+    };
+    mainProgram = "java";
+  };
+})
diff --git a/pkgs/development/compilers/openjdk/bootstrap/bootstrap.nix b/pkgs/development/compilers/openjdk/bootstrap/bootstrap.nix
new file mode 100644
index 000000000000..714d6afaf666
--- /dev/null
+++ b/pkgs/development/compilers/openjdk/bootstrap/bootstrap.nix
@@ -0,0 +1,61 @@
+{
+  callPackage,
+  lib,
+  newScope,
+  openjdk8,
+}:
+let
+  fetchGuixPatch = callPackage ./guix-patch.nix { };
+
+  baseScope = lib.makeScope newScope (self: {
+    inherit fetchGuixPatch;
+
+    jikes = self.callPackage ./1-base/jikes.nix { };
+    classpath-bootstrap = self.callPackage ./1-base/classpath-bootstrap.nix { };
+    jamvm-1-bootstrap = self.callPackage ./1-base/jamvm-1-bootstrap.nix { };
+    ant-bootstrap = self.callPackage ./1-base/ant-bootstrap.nix { };
+    ecj-bootstrap = self.callPackage ./1-base/ecj-bootstrap.nix { };
+    ecj-javac-wrapper = self.callPackage ./1-base/ecj-javac-wrapper.nix { };
+  });
+
+  preJdkScope = lib.makeScope newScope (self: {
+    inherit fetchGuixPatch;
+    inherit (baseScope)
+      ant-bootstrap
+      classpath-bootstrap
+      ecj-bootstrap
+      ecj-javac-wrapper
+      jamvm-1-bootstrap
+      ;
+
+    classpath = self.callPackage ./2-prejdk/classpath.nix { };
+    classpath-devel = self.callPackage ./2-prejdk/classpath-devel.nix { };
+    jamvm = self.callPackage ./2-prejdk/jamvm.nix { };
+    ecj-javac-wrapper-final = self.ecj-javac-wrapper.override {
+      jamvm-1-bootstrap = self.jamvm;
+      classpath-bootstrap = self.classpath-devel;
+    };
+    ecj4-bootstrap = self.callPackage ./2-prejdk/ecj4-bootstrap.nix { };
+    ecj4-javac-wrapper = self.ecj-javac-wrapper-final.override {
+      ecj-bootstrap = self.ecj4-bootstrap;
+    };
+    jamvm-with-ecj4 = self.jamvm.override {
+      ecj-javac-wrapper = self.ecj4-javac-wrapper;
+    };
+  });
+
+  jdkScope = lib.makeScope newScope (self: {
+    inherit fetchGuixPatch;
+    inherit (baseScope) ant-bootstrap;
+    inherit (preJdkScope) classpath-devel ecj4-javac-wrapper jamvm-with-ecj4;
+
+    icedtea = self.callPackage ./3-jdk/icedtea-7.nix { };
+    # jdk8u accepts a JDK 7 boot JDK, so nixpkgs' own openjdk8 can replace IcedTea 8
+    openjdk8 = openjdk8.override { jdk-bootstrap = self.icedtea; };
+  });
+in
+{
+  inherit (baseScope) jikes;
+  inherit (preJdkScope) classpath;
+  inherit (jdkScope) openjdk8 icedtea;
+}
diff --git a/pkgs/development/compilers/openjdk/bootstrap/guix-patch.nix b/pkgs/development/compilers/openjdk/bootstrap/guix-patch.nix
new file mode 100644
index 000000000000..055982d29c6b
--- /dev/null
+++ b/pkgs/development/compilers/openjdk/bootstrap/guix-patch.nix
@@ -0,0 +1,10 @@
+# https://codeberg.org/guix/guix/src/commit/fccd7554669ed49178948c75b9e5bbdc8d7265ad/gnu/packages/patches/
+{ fetchpatch }:
+let
+  guixPatchesCommit = "fccd7554669ed49178948c75b9e5bbdc8d7265ad";
+in
+name: sha256:
+fetchpatch {
+  inherit name sha256;
+  url = "https://codeberg.org/guix/guix/raw/commit/${guixPatchesCommit}/gnu/packages/patches/${name}";
+}
diff --git a/pkgs/development/compilers/openjdk/bootstrap/todo.txt b/pkgs/development/compilers/openjdk/bootstrap/todo.txt
new file mode 100644
index 000000000000..32334475d926
--- /dev/null
+++ b/pkgs/development/compilers/openjdk/bootstrap/todo.txt
@@ -0,0 +1,42 @@
+Eclipse Mirrors
+---------------
+
+Might need mirrors for https://archive.eclipse.org/.
+The Eclipse Mirrors mailing list might be worth a read.
+https://www.eclipse.org/lists/eclipse-mirrors/
+
+Multiple Stages
+---------------
+
+This PR introduces multiple stages, without much meaningful organization. Should there be only one stage, multiple? What I have right now doesn't really help isolation.
+
+Package Names
+-------------
+
+Packages are named their respective software. Should they have a '-bootstrap' suffix?
+
+Files Organization
+------------------
+
+Does it make sense?
+
+Maintainers
+-----------
+
+I wrote `maintainers = [];` everywhere.
+
+Licenses
+--------
+
+Gotta check that the licenses are correct and I didn't do any mistakes.
+
+Platforms
+---------
+
+Unix or Linux?
+
+Commits
+-------
+
+One massive commit?
+Separate commits? What's the rule?
diff --git a/pkgs/top-level/java-packages.nix b/pkgs/top-level/java-packages.nix
index 6b5823c078ae..e68ac0aff8fe 100644
--- a/pkgs/top-level/java-packages.nix
+++ b/pkgs/top-level/java-packages.nix
@@ -79,6 +79,8 @@ in
       openjdk11-bootstrap = temurin-bin.jdk-11;
       openjdk17-bootstrap = temurin-bin.jdk-17;
 
+      openjdk-source-bootstrap = callPackage ../development/compilers/openjdk/bootstrap/bootstrap.nix {};
+
       temurin-bin = lib.recurseIntoAttrs (
         let
           temurinLinux = import ../development/compilers/temurin-bin/jdk-linux.nix {
